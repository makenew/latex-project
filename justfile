document := "makenew-latex-project"

@build:
    latexmk -lualatex -cd -outdir=../build -interaction=nonstopmode -halt-on-error tex/{{ document }}.tex

@lint:
    cd tex && chktex {{ document }}.tex

@clean:
    rm -rf build
