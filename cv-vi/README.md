# CV — Bản tiếng Việt (Vietnamese version)

Một cây source cho mỗi vai trò (role):

```
roles/
  ai/       Thực tập sinh AI Agent
  backend/  Thực tập sinh Lập trình viên Back-end
  dev/      Thực tập sinh Lập trình viên Full-stack
  tester/   Thực tập sinh Kỹ sư QA
```

Build tất cả role (**bắt buộc XeLaTeX**):

```
./build.sh                 # tất cả role
./build.sh ai backend      # chỉ các role này
```

Mỗi role là một project LaTeX độc lập. Output nằm cạnh file này với tên
`TongThanhDat-Resume-0375718213-<role>.pdf` (mỗi role 1 trang).

Bản tiếng Anh: `../cv-en/`.

> **Build with XeLaTeX**, not pdflatex:
>
> ```
> latexmk -xelatex resume.tex
> ```
>
> `T1` + `inputenc` (the pdfLaTeX path) silently drops every Vietnamese
> diacritic in U+1EA0–U+1EF9. `TLCresume.sty` switches to `fontspec` under
> XeTeX/LuaTeX and sets `\XeTeXlinebreaklocale "vi"`.
> `babel-vietnamese` is not installed in this TeX Live, so no babel language
> option is used.

English source of truth: `../cv-en/` (and the repo root).

---

# data-science-tech-resume-template

[Github Repo](https://github.com/TimmyChan/data-science-tech-resume-template)

## OFFICIAL PUBLIC OVERLEAF TEMPLATE

https://www.overleaf.com/latex/templates/data-science-tech-resume-template/zcdmpfxrzjhv

Applicant tracking system (ATS), especially older ones, do not like PDFs that have links in them. If such an issue arises, simply take the output pdf and print to another pdf, which would be the quickest way to remove "active contents" in the file.

Update: _Note that for resumes, best practice is to keep the length to be one page; however, due to popular demand this template was updated to allow for multiple pages._

Resume template for data scientists, a complement to data-science-tech-cover-letter-template:
https://www.overleaf.com/latex/templates/data-science-tech-cover-letter-template/gbrcqktbsfxf

![cover_p1](./.github/assets/v3/data_science_tech_resume_template-1.png)
![cover_p2](./.github/assets/v3/data_science_tech_resume_template-2.png)

### Files:

- resume.tex: Main file
- \_header.tex: header code
- TLCresume.sty: style file containing formatting details
- section/objective: https://www.indeed.com/career-advice/resumes-cover-letters/resume-objective-examples
- section/skills: table of skills
- section/experience: projects or roles
- section/education: schools and stuff
- section/activities: optional, could comment out in resume.tex.

### Editor:

https://github.com/TimmyChan
https://www.linkedin.com/in/timmy-l-chan/

### Contributors:

- https://github.com/xiazeyu
- https://github.com/iamgmujtaba
- https://github.com/alejlatorre

### Last Updated: Oct 19th, 2025
