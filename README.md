# LaTeX Project Skeleton

[![GitHub Actions](https://github.com/makenew/latex-project/actions/workflows/check.yml/badge.svg)](https://github.com/makenew/latex-project/actions/workflows/check.yml)

Package skeleton for a LaTeX project.

## Description

<!-- makenew:start -->

Bootstrap a new LaTeX project in five minutes or less.

### Features

- Build a [LaTeX] project with [Latexmk] and [LuaLaTeX].
- Run development tasks with [just].
- Lint with [ChkTeX] and format with [latexindent].
- Build and release PDF artifacts with [GitHub Actions].
- Develop in the cloud with [GitHub Codespaces]
  using [LaTeX Workshop] in [Visual Studio Code].
- Consistent coding with [EditorConfig].

[EditorConfig]: https://editorconfig.org/
[GitHub Actions]: https://github.com/features/actions
[GitHub Codespaces]: https://github.com/features/codespaces
[LaTeX Workshop]: https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop
[Visual Studio Code]: https://code.visualstudio.com/

### Bootstrapping a new project

1. Create an empty (**non-initialized**) repository on GitHub.

1. Clone the main branch of this repository with

   ```text
   $ git clone --single-branch https://github.com/makenew/latex-project.git new-latex-project
   $ cd new-latex-project
   ```

   Optionally, reset to the latest [release] with

   ```text
   $ git reset --hard <version-tag>
   ```

1. Run

   ```text
   $ ./makenew.sh
   ```

   This will replace the boilerplate, delete itself,
   remove the git remote, remove upstream tags,
   and stage changes for commit.

1. Review, commit, and push the changes to GitHub with

   ```text
   $ git diff --cached
   $ git commit -m "Replace makenew boilerplate"
   $ git remote add origin git@github.com:<user>/<new-latex-project>.git
   $ git push -u origin main
   ```

1. Once the checks pass, [publish the first PDF](#publishing).

[release]: https://github.com/makenew/latex-project/releases

### Updating from this skeleton

If you want to pull in future updates from this skeleton,
you can fetch and merge in changes from this repository.

Add this as a new remote with

```text
$ git remote add upstream git@github.com:makenew/latex-project.git
```

You can then fetch and merge changes with

```text
$ git fetch --no-tags upstream
$ git merge upstream/main
```

<!-- makenew:end -->

## Development and Testing

### Quickstart

```text
$ git clone https://github.com/makenew/latex-project.git
$ cd latex-project
$ just
```

Primary development tasks are defined in the `justfile`.

### Source Code

The [source code] is hosted on GitHub.
Clone the project with

```text
$ git clone https://github.com/makenew/latex-project.git
```

[source code]: https://github.com/makenew/latex-project

### Requirements

- [just].
- A modern [LaTeX] distribution, e.g., [TeX Live],
  packaged with [LuaLaTeX] and [Latexmk].
- [ChkTeX] for linting and [latexindent] with its Perl dependencies for formatting.

[ChkTeX]: https://www.nongnu.org/chktex/
[LaTeX]: https://www.latex-project.org/
[Latexmk]: https://ctan.org/pkg/latexmk
[LuaLaTeX]: https://www.luatex.org/
[TeX Live]: https://www.tug.org/texlive/
[just]: https://just.systems/
[latexindent]: https://latexindentpl.readthedocs.io/

### Building

Build the PDF with

```text
$ just build
```

Rebuild the PDF whenever a source file changes with

```text
$ just watch
```

Remove the generated PDF and auxiliary files with

```text
$ just clean
```

### Tests

Lint code with

```text
$ just lint
```

Format code with

```text
$ just format
```

### Publishing

Push a new tag to publish the PDF on GitHub Releases.

```text
$ git tag --sign v1.2.3 -m v1.2.3
$ git push origin v1.2.3
```

## GitHub Actions

GitHub Actions dependencies are pinned in the [Actions lockfile].

[Actions lockfile]: https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies

## Contributing

Please submit and comment on bug reports and feature requests.

To submit a patch:

1. Fork it (<https://github.com/makenew/latex-project/fork>).
2. Create your feature branch (`git checkout -b my-new-feature`).
3. Make changes.
4. Commit your changes (`git commit -am 'Add some feature'`).
5. Push to the branch (`git push origin my-new-feature`).
6. Create a new Pull Request.

## License

This LaTeX project is licensed under the MIT license.

## Warranty

This software is provided by the copyright holders and contributors "as is" and
any express or implied warranties, including, but not limited to, the implied
warranties of merchantability and fitness for a particular purpose are
disclaimed.
In no event shall the copyright holder or contributors be liable for
any direct, indirect, incidental, special, exemplary, or consequential damages
(including, but not limited to, procurement of substitute goods or services;
loss of use, data, or profits; or business interruption) however caused and on
any theory of liability, whether in contract, strict liability, or tort
(including negligence or otherwise) arising in any way out of the use of this
software, even if advised of the possibility of such damage.
