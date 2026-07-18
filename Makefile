.PHONY: all clean watch

MAIN := resume.tex

all:
	latexmk -pdf -interaction=nonstopmode -halt-on-error -synctex=1 $(MAIN)

watch:
	latexmk -pdf -pvc -interaction=nonstopmode -halt-on-error -synctex=1 $(MAIN)

clean:
	latexmk -c $(MAIN)
