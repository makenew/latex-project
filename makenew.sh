#!/usr/bin/env bash

set -euo pipefail

fail() {
  echo "$1" >&2
  exit 1
}

check_env() {
  local cmd markers file status
  for cmd in git sed rm mise; do
    command -v "$cmd" >/dev/null || fail "Could not find '$cmd'."
  done
  [[ -d .git ]] || fail 'Run this script from the root of a fresh clone.'
  status=$(git status --porcelain)
  [[ -z $status ]] || fail 'Commit or stash your changes first.'
  git remote get-url origin >/dev/null || fail 'Expected an origin remote.'
  git ls-files --error-unmatch makenew.sh README.md LICENSE.txt justfile \
    tex/makenew-latex-project.tex .releaserc.json .github/workflows/actions.lock \
    .github/workflows/bootstrap.yml .github/workflows/format.yml \
    .github/workflows/semantic-release.yml >/dev/null
  markers=$(sed -En 's/^<!-- makenew:(start|end) -->[[:space:]]*$/\1/p' README.md)
  [[ $markers == $'start\nend' ]] || fail 'Expected one pair of makenew markers in README.md.'
  for file in README.md LICENSE.txt justfile; do
    [[ ! -e $file.sedbak && ! -L $file.sedbak ]] || fail "Backup already exists: $file.sedbak"
  done
}

replace() {
  local file=$1
  shift
  sed -i.sedbak "$@" "$file"
  rm "$file.sedbak"
}

escape() {
  printf '%s\n' "$1" | sed 's/[\\&|]/\\&/g'
}

remove_workflow() {
  local workflow=".github/workflows/$1.yml"
  mise --no-config exec yq@4.55.1 -- yq -i -I 4 "
    del(.workflows[\"$workflow\"]) |
    ([.workflows[][]] | unique) as \$refs |
    .dependencies |= pick(\$refs)
  " .github/workflows/actions.lock
  git rm "$workflow"
}

check_env
read -r -p '> Project title (My Project): ' title
read -r -p '> Project description: ' description
read -r -p '> Author name (Linus Torvalds): ' author
read -r -p '> GitHub user or organization name (my-user): ' owner
read -r -p '> GitHub repository name (my-project): ' repo
read -r -p '> Main document name without .tex (my-project): ' document
read -r -p '> Enable automatic formatting on pull requests? [y/N] ' format
read -r -p '> Enable automatic versioning with semantic-release? [y/N] ' semantic

[[ -n $title && -n $description && -n $author ]] || fail 'Title, description, and author are required.'
[[ $title$description$author != *[[:cntrl:]]* ]] || fail 'Control characters are not supported.'
[[ $owner =~ ^[a-zA-Z0-9][a-zA-Z0-9-]*$ ]] || fail 'Invalid GitHub owner.'
[[ $repo =~ ^[a-zA-Z0-9_.-]+$ && $repo != . && $repo != .. ]] || fail 'Invalid GitHub repository name.'
[[ $document =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]*$ ]] || fail 'Use letters, digits, underscores, and hyphens for the document name.'
for answer in "$format" "$semantic"; do
  case $answer in
  '' | [Yy] | [Yy][Ee][Ss] | [Nn] | [Nn][Oo]) ;;
  *) fail 'Answer yes or no for automatic formatting and versioning.' ;;
  esac
done

remove_workflow bootstrap
if [[ $format != [Yy]* ]]; then
  remove_workflow format
  replace README.md -e '/^The Format workflow /d'
fi
if [[ $semantic != [Yy]* ]]; then
  remove_workflow semantic-release
  git rm .releaserc.json
  replace README.md -e '/^#### Automatic$/,/^#### Manual$/ { /^#### Manual$/N; d; }'
fi

replace README.md \
  -e '/^<!-- makenew:start -->[[:space:]]*$/,/^<!-- makenew:end -->[[:space:]]*$/c\
TODO
' \
  -e "s|makenew-latex-project|$document|g" \
  -e "s|github\.com/makenew/latex-project|github.com/$owner/$repo|g" \
  -e "s|^[$] cd latex-project$|$ cd $repo|" \
  -e "s|^# LaTeX Project Skeleton$|# $(escape "$title")|" \
  -e "s|^Skeleton for a LaTeX project\.$|$(escape "$description")|"
replace LICENSE.txt -e "s|Evan Sosenko|$(escape "$author")|"
replace justfile -e "s|makenew-latex-project|$document|"
if [[ $document != makenew-latex-project ]]; then
  git mv tex/makenew-latex-project.tex "tex/$document.tex"
fi

git for-each-ref --format='delete %(refname)' refs/tags | git update-ref --stdin
git remote rm origin
git rm makenew.sh
git add --update
echo 'Review the changes with git diff --cached.'
