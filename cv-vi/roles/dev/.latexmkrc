# Vietnamese diacritics (U+1EA0-U+1EF9) are silently dropped by pdfLaTeX's
# T1+inputenc path. Force XeLaTeX so a bare "latexmk resume.tex" just works.
#   $pdf_mode 5 = XeLaTeX  (1=pdfLaTeX, 2=LuaLaTeX, 3=luaTeX, 4=TeX, 6=luaHBTeX)
$pdf_mode = 5;
