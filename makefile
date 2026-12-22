.PHONY: standalone pdf full bibtex makeindex makeglossaries clean cleanfig mrproper
mainfile=syslinauto
# Tous les fichiers produits par la compilation (aux, log, toc, mtc, idx, gls,
# _minted...) vont dans $(BUILD) ; seul le PDF final est copié à la racine.
BUILD=build
LATEX=pdflatex -shell-escape -output-directory=$(BUILD)

pdf: standalone | $(BUILD)/tex
	$(LATEX) $(mainfile)
	cp $(BUILD)/$(mainfile).pdf .

# Les .aux des fichiers \include{tex/...} sont écrits dans $(BUILD)/tex/
$(BUILD)/tex:
	mkdir -p $@

bibtex:
	cd $(BUILD) && BIBINPUTS=..: bibtex $(mainfile) || true
makeindex:
	cd $(BUILD) && makeindex $(mainfile)
makeglossaries:
	makeglossaries -d $(BUILD) $(mainfile)

standalone:
	$(MAKE) -f makefile_standalone

# livre complet : latexmk (cf. latexmkrc) enchaîne pdflatex, bibtex,
# makeindex et makeglossaries jusqu'à ce que les références soient stables
full: standalone
	latexmk
	cp $(BUILD)/$(mainfile).pdf .

clean:
	rm -rf $(BUILD)
cleanfig:
	rm -f figtikz/*.dpth figtikz/*.glo figtikz/*.glo-abr figtikz/*.idx figtikz/*.ist figtikz/*.log figtikz/*.mtc figtikz/*.mtc0 figtikz/*.slo figtikz/*.maf     figtikz/*.ilg figtikz/*.ind figtikz/*.acn figtikz/*.dep figtikz/*.mw
mrproper: clean cleanfig
