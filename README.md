# Systèmes et automatique linéaires

## Contexte

Ce document est le résultat de l'enseignement dispensé de janvier 2018 
à juin 2022 en deuxième année de l'ESME Sudria. Celui-ci était associé 
au module de Systèmes Mécaniques et Automatiques (SMA). Le contenu
s'adresse aux étudiants du cycle ingénieur.

## Compilation

### Prérequis
- Distribution TeX Live (version complète recommandée) avec `pdflatex`, `latexmk`, `bibtex`, `makeindex` et `makeglossaries`
- `make`
- Python et [Pygments](https://pygments.org/) (`pip install Pygments`), requis par le package `minted`
- Packages locaux `mintedscilabfmv`, `tcoloresme` et `siunitxfmv` : fournis dans `preamble/`, ils ne sont **pas** installés automatiquement. Copiez-les dans votre arbre TeX utilisateur (Linux/macOS) :
  ```
  d="$(kpsewhich -var-value TEXMFHOME)/tex/latex/syslinauto"
  mkdir -p "$d" && cp preamble/*.sty "$d"
  ```
  Vérification : `kpsewhich tcoloresme.sty` doit afficher un chemin. Pensez à recopier les fichiers si le dépôt les met à jour.
- Packages de l'auteur `tikzfmv`, `mathfmv`, `schemablocfmv`, `gfluence`, `vecteurs`, `tdexoq`, `routhtab` et `poles` : ils ne sont pas dans ce dépôt mais dans [FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf). Sans eux, ni les figures TikZ (`make standalone`) ni le livre ne compilent :
  ```
  git clone https://github.com/FilipeVasconcelos/texmf.git /tmp/texmf-fmv
  d="$(kpsewhich -var-value TEXMFHOME)/tex/latex"
  mkdir -p "$d" && cp -r /tmp/texmf-fmv/tex/latex/* "$d"
  ```
  Vérification : `kpsewhich tikzfmv.sty` doit afficher un chemin.
- Avec une installation TeX Live partielle (paquets Debian/Ubuntu), il faut au minimum : `texlive-latex-extra texlive-science texlive-lang-french texlive-pictures texlive-fonts-extra texlive-font-utils texlive-bibtex-extra`, ainsi que `ghostscript` (conversion des figures EPS).

### Compiler une partie du livre
Pour ne compiler que certains chapitres, écrire la ligne `\includeonly{...}` voulue dans un fichier `includeonly.local` (ignoré par git) au lieu de décommenter `syslinauto.tex` :
```
echo '\includeonly{tex/annexe_des}' > includeonly.local   # supprimer le fichier pour revenir au livre complet
```

### Commandes
```
make full    # figures TikZ puis livre complet avec latexmk (cf. latexmkrc) :
             # bibliographie, index, glossaires et passes jusqu'à références stables
make pdf     # compile le PDF (une passe)
make clean   # supprime le dossier build/
```

La compilation utilise `pdflatex -shell-escape` (nécessaire à `minted`). 
Les fichiers auxiliaires (`.aux`, `.log`, `.toc`, index, glossaires, `_minted`…) sont écrits dans le dossier `build/` (ignoré par git) ; seul `syslinauto.pdf` est copié à la racine.
Le dossier `figtikz/` est généré par `make standalone` à partir de plus de 400 figures : la première compilation est très longue.


## PDF (dernière version)
[PDF](syslinauto.pdf)

## Sommaire 

### Chapitres :
 * Chapitre 1 - Systèmes linéaires, continus
 * Chapitre 2 - Schémas fonctionnels 
 * Chapitre 3 - Modélisation des SLCI 
 * Chapitre 4 - Analyse fréquentielle 
 * Chapitre 5 - Asservissement Linéaire 
 * Chapitre 6 - Performances des systèmes 
 * Chapitre 7 - Stabilité des systèmes asservis 
 * Chapitre 8 - Correction des systèmes asservis
 * Chapitre 9 - Représentation d'état 
### Annexes :
 * Annexe A - Alphabet Grec
 * Annexe B - Unités du Système International  
 * Annexe C - Pierre-Simon de Laplace 
 * Annexe D - Transformation de Laplace 
 * Annexe E - Les nombres complexes 
 * Annexe F - Analyse de Fourier 
 * Annexe G - Équations différentielles à coefficients constants 
 * Annexe H - Décomposition en éléments simples 
 * Annexe I - Systèmes du second ordre 
 * Annexe J - Initiation à Scilab 
 * Annexe K - Initiation à Matlab 
 * Annexe L - \'Echelle logarithmique et le décibel 
 * Annexe M - Transformée de Laplace inverse 
 * Annexe N - Abaque de Black-Nichols 
 * Annexe O - Principe de l'argument de Cauchy 
 * Annexe P - Lieu d'Evans (lieu des racines) 
 * Annexe Q - Différentes architectures des correcteurs PID

## Page de couverture (Illustration : Lorraine Bayard)
<img src="fig/cover/premiere_page.png" width="256"> <img src="fig/cover/quatrieme_page.png" width="256">

## Auteur
[Filipe Manuel Vasconcelos (Enseignant à ESME Lille)](https://sites.google.com/site/filipemanuelvasconcelos)
