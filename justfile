document := "makenew-latex-project"

latexmk := "latexmk -lualatex -cd -outdir=../build -interaction=nonstopmode -halt-on-error"
latexindent := "latexindent -s -c=build/ -y=\"defaultIndent:'  '\""

@build:
    {{ latexmk }} tex/{{ document }}.tex

@watch:
    {{ latexmk }} -pvc -view=none tex/{{ document }}.tex

@lint:
    cd tex && chktex {{ document }}.tex
    mkdir -p build
    find tex -type f -name '*.tex' -exec {{ latexindent }} -k {} +

@format:
    mkdir -p build
    find tex -type f -name '*.tex' -exec {{ latexindent }} -w {} +

@clean:
    rm -rf build
