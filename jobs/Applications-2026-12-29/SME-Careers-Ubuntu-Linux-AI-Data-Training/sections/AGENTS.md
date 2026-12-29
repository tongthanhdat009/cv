<!-- Parent: ../AGENTS.md -->
<!-- Generated: 2026-09-04 | Updated: 2026-09-04 -->

# sections

## Purpose
Resume body fragments `\input`ed by `resume.tex`. One file per section; `experience.tex` = projects, `work_experience.tex` = jobs.

## Key Files
| File | Description |
|------|-------------|
| `experience.tex` | Active projects (Áo Dài, Airline, PhoBERT, Store Mgmt); most entries commented out |
| `work_experience.tex` | Active jobs (TechVanguard intern, Garena observer); old roles commented out |
| `objective.tex` | Objective variants per role, toggle by uncommenting |
| `skills.tex` | 4-row skills table (languages, tools/DB, FE/BE, comms) |
| `education.tex` | Saigon University IT entry |
| `certification.tex` | TOEIC 695 entry + commented template |
| `activities.tex` | Esports club entry |

## For AI Agents

### Working In This Directory
- Toggle entries by commenting/uncommenting `%`, never delete — per-role PDFs reuse them.
- Keep each entry: `\subsection{\texorpdfstring{Title \hfill Date}{...}}` + `zitemize` bullets, tech stack first bullet.
- Tailor per role: dev → full-stack projects, tester → QA block in `experience.tex`, AI → PhoBERT/Vertex AI bullets.

### Testing Requirements
- Recompile parent `resume.tex` after edits; check 1-page fit.

### Common Patterns
- Commented blocks = inactive pool for alternate role versions.

## Dependencies

### Internal
- `../TLCresume.sty` — `\skills`, `zitemize`
- `../resume.tex` — include order

<!-- MANUAL: Any manually added notes below this line are preserved on regeneration -->
