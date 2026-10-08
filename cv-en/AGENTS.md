<!-- Generated: 2026-09-04 | Updated: 2026-09-04 -->

# cv

## Purpose
LaTeX resume (Overleaf TLC template fork). Single-page PDF output. Personal CV of Tống Thành Đạt.

## Key Files
| File | Description |
|------|-------------|
| `resume.tex` | Main doc: contact `\def`s + section order, `\input`s header/sections |
| `_header.tex` | Fancyhdr contact header (`first_page` / `others` styles) |
| `TLCresume.sty` | Style pkg: fonts, margins, colors, `zitemize`, `\skills` |
| `TongThanhDat-Resume-0375718213-{dev,tester,AI}.pdf` | Per-role built outputs |
| `resume.pdf` / `.aux` / `.log` / `.fls` / `.fdb_latexmk` / `.synctex.gz` / `.out` | Build artifacts, do not edit |

## Subdirectories
| Directory | Purpose |
|-----------|---------|
| `sections/` | Resume body sections (see `sections/AGENTS.md`) |

## For AI Agents

### Working In This Directory
- Edit `resume.tex` defs (`\name`, `\phone`, `\email`, `\role`) for header; reorder/toggle sections via `\input` lines.
- Style tweaks go in `TLCresume.sty` (`highlight` color, margins); header layout in `_header.tex`.
- Inactive content lives commented out with `%` — uncomment to restore, don't rewrite.
- Personal data here — keep edits minimal, no placeholder lorem.

### Testing Requirements
- Compile check: `latexmk -pdf resume.tex` (or `pdflatex`). Zero errors, 1-page target.
- Verify per-role PDFs rebuild after content edits.

### Common Patterns
- `\input{sections/<name>}` per section; `\skills{...}` bold label; `zitemize` tight bullets.
- Dates right-aligned via `\hfill`; links via `\href`.

## Dependencies

### External
- TeX Live: `sourcesanspro`, `moresize`, `fancyhdr`, `titlesec`, `enumitem`, `hyperref`, `xcolor`, `geometry`.

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
