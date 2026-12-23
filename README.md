# LaTeX Project Skeleton

[![GitHub Actions](https://github.com/makenew/latex-project/actions/workflows/check.yml/badge.svg)](https://github.com/makenew/latex-project/actions/workflows/check.yml)

Skeleton for a LaTeX project.

## Description

<!-- makenew:start -->

Start a LaTeX project that builds a PDF locally and on GitHub Actions.
The skeleton includes a minimal article,
a dev container with LaTeX Workshop,
and a release workflow that attaches the PDF to each new tag.

### Bootstrapping a new project

1. Create an empty GitHub repository.

1. Clone this skeleton with

   ```text
   $ git clone --single-branch https://github.com/makenew/latex-project.git new-project
   $ cd new-project
   ```

1. Run `./makenew.sh` from the clean clone.
   You need Bash, Git, sed, and [mise] to run the script.
   The script asks for the document name and whether to enable automatic formatting and versioning.
   Both are off by default.
   It renames the document and removes the template instructions, the script, the `origin` remote, and local tags.
   It stages the changes for review.

1. Review the changes and build the document before pushing to the new repository.

   ```text
   $ git diff --cached
   $ just lint build
   $ git commit -m "Replace makenew boilerplate"
   $ git remote add origin git@github.com:<owner>/<repo>.git
   $ git push -u origin main
   ```

[mise]: https://mise.jdx.dev/getting-started.html

### Updating from this skeleton

Add the skeleton as a remote once:

```text
$ git remote add upstream https://github.com/makenew/latex-project.git
```

Fetch and merge updates without importing the skeleton's tags:

```text
$ git fetch --no-tags upstream
$ git merge upstream/main
```

<!-- makenew:end -->

## Development

### Quickstart

```text
$ git clone https://github.com/makenew/latex-project.git
$ cd latex-project
$ just
```

Edit `tex/makenew-latex-project.tex` and run `just` to build `build/makenew-latex-project.pdf`.
Keep included files and assets in `tex/`.
Latexmk runs from that directory, so paths in the document are relative to it.

### Requirements

Open the project in [GitHub Codespaces] or install [just] and a TeX distribution such as [TeX Live].
The build uses [Latexmk] and [LuaLaTeX].
Linting and formatting also require [ChkTeX] and [latexindent] with its Perl dependencies.

[ChkTeX]: https://www.nongnu.org/chktex/
[GitHub Codespaces]: https://github.com/features/codespaces
[just]: https://just.systems/
[latexindent]: https://latexindentpl.readthedocs.io/
[Latexmk]: https://ctan.org/pkg/latexmk
[LuaLaTeX]: https://www.luatex.org/
[TeX Live]: https://tug.org/texlive/

### Tasks

| Command       | What it does                                           |
| ------------- | ------------------------------------------------------ |
| `just build`  | Build the PDF (default).                               |
| `just watch`  | Rebuild the PDF whenever a source file changes.        |
| `just lint`   | Run ChkTeX and check LaTeX formatting.                 |
| `just format` | Format the `.tex` files under `tex/` with latexindent. |
| `just clean`  | Remove `build/`, including the PDF and backups.        |

## Publishing

Push a new tag to publish the PDF on [GitHub Releases] with generated release notes.
Use a tag such as `v1.2.3-rc.1` for a prerelease.
The release workflow uses the built-in GitHub token.

```text
$ git tag --sign v0.1.0 -m v0.1.0
$ git push origin v0.1.0
```

[GitHub Releases]: https://github.com/makenew/latex-project/releases

### Versioning

#### Automatic

After the first release,
[semantic-release] uses the [commit messages] to decide when to trigger the Version workflow and which version to release.

[commit messages]: https://semantic-release.gitbook.io/semantic-release/#commit-message-format
[semantic-release]: https://semantic-release.gitbook.io/semantic-release/

#### Manual

Run the [Version workflow] on GitHub or use the GitHub CLI to create a signed tag:

```text
$ gh workflow run version.yml --raw-field version=patch
```

Set `version` to an explicit tag or use `major`, `minor`, or `patch` to increment the highest stable `v`-prefixed SemVer tag on the selected branch.

[Version workflow]: https://github.com/makenew/latex-project/actions/workflows/version.yml

## GitHub Actions

The Check workflow lints the LaTeX sources and uploads the PDF as a build artifact on pull requests and pushes to `main`.
The [Actions lockfile] pins workflow dependencies.

[Actions lockfile]: https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies

### Optional workflows

The Format workflow signs and pushes formatting changes on pull requests from this repository targeting `main`.
The Version workflow signs and pushes tags.
Signing commits or tags in GitHub Actions requires these repository secrets:

- `GH_TOKEN`: A personal access token with write access to repository contents.
- `GIT_USER_NAME` and `GIT_USER_EMAIL`: The committer's name and email address.
- `GPG_PRIVATE_KEY` and `GPG_PASSPHRASE`: The signing key and its passphrase.

## Contributing

Please submit bug reports and feature requests on [GitHub Issues].
Run `just lint build` before opening a pull request.

[GitHub Issues]: https://github.com/makenew/latex-project/issues

## License

This project is licensed under the [MIT license](LICENSE.txt).
