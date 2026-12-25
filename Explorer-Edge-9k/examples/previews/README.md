# Previsualizaciones

Cada ejemplo tiene `docs/preview.tex` (LaTeX) y su imagen `docs/preview.png`.
El estilo común está en `minimalista.tex`. Para regenerar una:

```bash
cd ../vhdl/07_pulsadores/docs
pdflatex preview.tex && pdftocairo -png -singlefile -r 110 preview.pdf preview
```
