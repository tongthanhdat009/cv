<!-- Updated: 2026-12-11 -->

# cv

## Purpose

LaTeX resume (Overleaf TLC template fork) for Tống Thành Đạt. Single-page PDF output.
`root/` is the base CV template; copy `root/` per target job into `jobs/` and tailor content there.

## Directory Structure

| Path                   | Purpose                                                               |
| ---------------------- | --------------------------------------------------------------------- |
| `root/`                | Base LaTeX CV template (`resume.tex`, `_header.tex`, `TLCresume.sty`, `sections/`). Source of truth to copy per job. |
| `jobs/`                | Job-specific tailored CV copies and job descriptions.                 |
| `.vscode/settings.json`| Sets `latex-workshop.latex.build.forceRecipeUsage: false` so `% !TeX TS-program = xelatex` is respected. |

## Key Files (inside `root/` and each `jobs/<job>/`)

| File                                                                              | Description                                                          |
| --------------------------------------------------------------------------------- | --------------------------------------------------------------------- |
| `resume.tex`                                                                      | Main doc: `% !TeX TS-program = xelatex`, contact `\def`s, section order |
| `_header.tex`                                                                     | Fancyhdr contact header (`first_page` / `others` styles)             |
| `TLCresume.sty`                                                                   | Style pkg: fonts, margins, colors, `zitemize`, `\skills`             |
| `sections/`                                                                       | Resume body sections (`objective`, `education`, `skills`, `experience`, `activities`) |
| `resume.pdf` / `.aux` / `.log` / `.fls` / `.fdb_latexmk` / `.synctex.gz` / `.out` | Build artifacts, do not edit                                         |

## For AI Agents

### Working In This Repo

- Treat `root/` as the base template. When tailoring for a job, copy `root/` into `jobs/<job-name>/` and edit that copy; only edit `root/` for global updates.
- Edit `resume.tex` defs (`\name`, `\phone`, `\email`, `\role`) for header; reorder/toggle sections via `\input` lines.
- Style tweaks go in `TLCresume.sty` (`highlight` color, margins); header layout in `_header.tex`.
- Inactive content lives commented out with `%` — uncomment to restore, don't rewrite.
- Personal data here — keep edits minimal, no placeholder lorem.

### Testing Requirements

- Compile with **XeLaTeX** (`latexmk -xelatex -interaction=nonstopmode resume.tex` or `xelatex resume.tex`). Do **not** use `pdflatex`: `\name{TỐNG THÀNH ĐẠT}` contains Vietnamese Unicode characters (`U+1ED0`, `U+1EA0`) that fail under `pdflatex`.
- Target: 0 errors, 1-page PDF output.

### Common Patterns

- `\input{sections/<name>}` per section; `\skills{...}` bold label; `zitemize` tight bullets.
- Dates right-aligned via `\hfill`; links via `\href`.

## Dependencies

- **MiKTeX / TeX Live**: `sourcesanspro`, `moresize`, `fancyhdr`, `titlesec`, `enumitem`, `hyperref`, `xcolor`, `geometry`.
- **Perl** (e.g. Strawberry Perl) required on Windows for `latexmk`.

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->

### Projects under maintenance

- Omit Odoo Multi-Channel & AI Gateway and Flashcard Learning Hub (`Flashcard-Learning-Hub`) from every new CV and cover letter until Đạt asks to include them again. This applies to job-specific versions and material reused from `jobs/`. Check the final text and links for references to either project.
