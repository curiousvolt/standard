# Classic Academic LaTeX Standard — latexmk configuration
# Ensures TEXINPUTS and BIBINPUTS resolve cleanly whether invoked from latex/ or latex/examples/

ensure_path('TEXINPUTS', './', '../', './snippets//', '../snippets//');
ensure_path('BIBINPUTS', './', '../');

$pdf_mode = 1;
$out_dir = '.';
$aux_dir = 'build';

$pdflatex = 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$bibtex_use = 2;

$clean_ext = 'synctex.gz nav snm vrb run.xml bcf idx ind ilg bbl blg';
