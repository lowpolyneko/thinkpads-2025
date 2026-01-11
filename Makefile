all: thinkpads-2025.pdf thinkpads-2025.handout.pdf

thinkpads-2025.pdf: thinkpads-2025.tex

pacakge.handout.pdf: thinkpads-2025.handout.tex

thinkpads-2025.handout.tex: thinkpads-2025.tex
	sed '1s/\documentclass{beamer}/\documentclass[handout]{beamer}/' $^ > $@

%.pdf: %.tex
	latexmk -pdf -shell-escape -use-make $^

clean:
	latexmk -CA
	rm -f thinkpads-2025.handout.tex *.snm *.nav *.vrb *.pyg
	rm -rf _minted-*/ svg-inkscape/

.PHONY: all clean
