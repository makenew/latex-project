document := "makenew-latex-project.tex"
latexmk := "latexmk -lualatex -cd -interaction=nonstopmode"

default: build

@build:
    {{ latexmk }} -halt-on-error tex/{{ document }}

@watch:
    {{ latexmk }} -pvc -view=none tex/{{ document }}

[working-directory("tex")]
@lint:
    chktex {{ document }}

@format:
    git ls-files -z 'tex/*.tex' | xargs -0 latexindent -s -wd -y="defaultIndent:'  '"

@clean:
    {{ latexmk }} -C tex/{{ document }}
    rm -f tex/indent.log
