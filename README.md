# Personal CV (Tống Thành Đạt)

LaTeX resume based on the Overleaf TLC template, structured for tailoring per job application.

## Structure

- `root/` — Base CV template (`resume.tex`, `_header.tex`, `TLCresume.sty`, `sections/`).
- `jobs/` — Job-specific copies of `root/` tailored to each role/JD.
- `.vscode/settings.json` — Enables LaTeX Workshop magic comments (`% !TeX TS-program = xelatex`) for auto-compile on save.

## Workflow

1. Copy `root/` to `jobs/<company-or-role>/`.
2. Edit `resume.tex` (`\role`, section order) and `sections/*.tex` in the job folder.
3. Build a 1-page PDF with XeLaTeX:
   ```bash
   latexmk -xelatex -interaction=nonstopmode resume.tex
   ```
   *(Requires **XeLaTeX** because the header name `TỐNG THÀNH ĐẠT` uses Vietnamese Unicode characters; `pdflatex` will fail on `U+1ED0` / `U+1EA0`.)*

## Requirements

- **MiKTeX** or **TeX Live** (with `xelatex` and `sourcesanspro`, `moresize`, `fancyhdr`, `titlesec`, `enumitem`, `hyperref`, `xcolor`, `geometry`).
- **Perl** (e.g. Strawberry Perl on Windows) for `latexmk`.
