#!/usr/bin/env bash

set -eu
set -o pipefail

fail() {
  echo "$1" >&2
  exit 1
}

check_env() {
  local cmd status markers file
  for cmd in git sed rm; do
    command -v "$cmd" >/dev/null || fail "Could not find '$cmd'."
  done
  [[ -d .git ]] || fail 'Run this script from the root of a fresh clone.'
  status=$(git status --porcelain --untracked-files=normal)
  [[ -z $status ]] || fail 'Commit or stash your changes first.'
  git remote get-url origin >/dev/null || fail 'Expected an origin remote.'
  git ls-files --error-unmatch makenew.sh README.md LICENSE.txt justfile \
    tex/makenew-latex-project.tex .github/workflows/_build.yml .github/workflows/check.yml >/dev/null
  markers=$(sed -En 's/^<!-- makenew:(start|end) -->[[:space:]]*$/\1/p' README.md)
  [[ $markers == $'start\nend' ]] || fail 'Expected one pair of makenew markers in README.md.'
  git ls-files -z | while IFS= read -r -d '' file; do
    [[ ! -e $file.sedbak && ! -L $file.sedbak ]] || fail "Backup already exists: $file.sedbak"
  done
  echo
  echo 'Ready to bootstrap your new project!'
  echo
}

stage_env() {
  echo
  echo 'Removing origin and tags.'
  git for-each-ref --format='delete %(refname)' refs/tags | git update-ref --stdin
  git remote rm origin
  echo
  git rm makenew.sh
  echo
  echo 'Staging changes.'
  git add --update
  echo
  echo 'Done!'
  echo
}

replace() {
  local file=$1
  shift
  sed -i.sedbak "$@" "./$file"
  rm "./$file.sedbak"
}

escape() {
  printf '%s\n' "$1" | sed 's/[\\&|]/\\&/g'
}

makenew() {
  echo 'Answer all prompts.'
  echo 'There are no defaults.'
  echo 'Example values are shown in parentheses.'
  read -r -p '> Project title (My Project): ' mk_title
  read -r -p '> Short project description (Awesome paper.): ' mk_description
  read -r -p '> Author name (Linus Torvalds): ' mk_author
  read -r -p '> GitHub user or organization name (my-user): ' mk_user
  read -r -p '> GitHub repository name (my-repo): ' mk_repo
  read -r -p '> Main document name without .tex (my-project): ' mk_name

  [[ -n $mk_title && -n $mk_description && -n $mk_author ]] || fail 'Title, description, and author are required.'
  [[ $mk_title$mk_description$mk_author != *[[:cntrl:]]* ]] || fail 'Control characters are not supported.'
  [[ $mk_user =~ ^[a-zA-Z0-9][a-zA-Z0-9-]*$ ]] || fail 'Invalid GitHub owner.'
  [[ $mk_repo =~ ^[a-zA-Z0-9_.-]+$ && $mk_repo != . && $mk_repo != .. ]] || fail 'Invalid GitHub repository name.'
  [[ $mk_name =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]*$ ]] || fail 'Invalid document name.'

  echo
  echo 'Replacing boilerplate.'
  local file
  git grep --cached -Ilz 'makenew' -- . ':!makenew.sh' |
    while IFS= read -r -d '' file; do
      replace "$file" \
        -e "s|makenew-latex-project|$mk_name|g" \
        -e "s|makenew/latex-project|$mk_user/$mk_repo|g"
    done

  replace README.md \
    -e '/^<!-- makenew:start -->[[:space:]]*$/,/^<!-- makenew:end -->[[:space:]]*$/c\
TODO
' \
    -e "s|^[$] cd latex-project$|$ cd $mk_repo|" \
    -e "s|^# LaTeX Project Skeleton$|# $(escape "$mk_title")|" \
    -e "s|^Package skeleton for a LaTeX project\.$|$(escape "$mk_description")|"
  replace LICENSE.txt -e "s|Evan Sosenko|$(escape "$mk_author")|"

  if [[ $mk_name != makenew-latex-project ]]; then
    git mv tex/makenew-latex-project.tex "tex/$mk_name.tex"
  fi
}

check_env
makenew
stage_env
exit
