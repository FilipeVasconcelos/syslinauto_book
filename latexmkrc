# Configuration de latexmk (make full, CI) : compilation dans build/,
# passes relancées tant que les références ne sont pas stables, bibtex,
# makeindex et makeglossaries lancés seulement quand c'est nécessaire.
@default_files = ('syslinauto.tex');
$pdf_mode = 1;
$pdflatex = 'pdflatex -shell-escape -interaction=nonstopmode -file-line-error %O %S';
$out_dir = 'build';
$bibtex_use = 2;
# les .aux des \include{tex/...} sont écrits dans build/tex/
system('mkdir -p build/tex');

# glossaires (glossaries-extra) : principal, acronymes, symboles
sub run_makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    my @args = ('-q');
    push @args, '-d', $path if $path;
    return system('makeglossaries', @args, $base_name);
}
add_cus_dep('glo', 'gls', 0, 'run_makeglossaries');
add_cus_dep('acn', 'acr', 0, 'run_makeglossaries');
add_cus_dep('slo', 'sls', 0, 'run_makeglossaries');
push @generated_exts, qw(glo gls glg acn acr alg slo sls slg ist);
