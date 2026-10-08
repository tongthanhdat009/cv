# Backend Intern CV Implementation Plan

**Goal:** Ship English and Vietnamese one-page Backend Developer Intern CV variants tailored to Nam Phuong Technology's Backend Intern JD.
**Architecture:** Keep the existing per-role self-contained LaTeX trees. Use the current `backend` role as the dedicated variant, with JD-targeted objective, skills, and three backend projects; build scripts discover the role automatically.
**Tech Stack:** LaTeX, pdfLaTeX (English), XeLaTeX (Vietnamese), `latexmk`, Poppler `pdfinfo`/`pdftotext`.

## Global Constraints

- Preserve unrelated working-tree changes.
- Keep every role PDF to exactly one page.
- Build Vietnamese CV with XeLaTeX and require `missing glyphs: 0`.
- Do not claim database optimization without evidence in the source project descriptions.
- Keep the selected projects aligned to REST APIs, business logic, databases, .NET/C#, testing, deployment, and teamwork.

### Task 1: Audit and tailor Backend Intern content
**Files:** Modify `cv-en/roles/backend/sections/skills.tex`, `cv-vi/roles/backend/sections/skills.tex`; review existing `objective.tex` and `experience.tex`.
**Interfaces:**
- Consumes: Existing `backend` role section fragments and extracted JD requirements.
- Produces: ATS-visible OOP/data-structures/algorithms skills and the existing three-project set.
- [x] Confirm objective and projects are truthful and JD-focused.
- [x] Add explicit OOP and data structures/algorithms keywords without changing unrelated roles.

### Task 2: Document the new role
**Files:** Modify `cv-en/README.md`, `cv-vi/README.md`.
**Interfaces:**
- Consumes: `backend` role directory and build-script role discovery.
- Produces: Accurate role inventory for both language trees.
- [x] List `backend` as Backend Developer Intern in both READMEs.

### Task 3: Build and verify outputs
**Files:** Generate `cv-en/TongThanhDat-Resume-0375718213-backend.pdf` and `cv-vi/TongThanhDat-Resume-0375718213-backend.pdf` plus local LaTeX build artifacts.
**Interfaces:**
- Consumes: Completed backend role sources.
- Produces: One-page English and Vietnamese PDFs.
- [x] Run both role-specific build commands.
- [x] Check `pdfinfo` reports one page for each PDF.
- [x] Check Vietnamese log has zero missing glyphs and both logs have no fatal/error output.
- [x] Render both PDFs and inspect the final page images for clipping, overflow, or unreadable text.
