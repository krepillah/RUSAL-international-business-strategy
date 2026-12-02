# RUSAL — International Business Strategy

The introduction has been translated from the current Google Docs draft into British English. Its two citations and all six existing bibliography records have been migrated. Other prose and charts have not yet been migrated.
Section names and the cover title are provisional. Introduction and Conclusion are unnumbered and appear in the contents; the five main sections are numbered 1 to 5. References is also unnumbered.

## Files

- `main.tex`: document entry point.
- `preamble.tex`: fonts, margins, spacing, page numbers and packages.
- `metadata.tex`: working title and cover fields. Complete bracketed fields before submission.
- `frontmatter/`: title page.
- `sections/`: one file per planned main section.
- `figures/`: finished charts and their LaTeX sources.
- `tables/`: reusable table sources.
- `data/`: underlying chart datasets.
- `sources/`: assignment brief and evidence documents.
- `references.bib`: six records from Google Docs; primary documents have not been re-audited during migration.
- `build/`: generated PDF and auxiliary files, ignored by Git.
- `.vscode/`: LaTeX Workshop build configuration.

## Build

Open this folder in VS Code with LaTeX Workshop installed, open `main.tex`,
and select the `XeLaTeX + BibTeX + XeLaTeX x2` recipe. Alternatively, run
`powershell -ExecutionPolicy Bypass -File .\build.ps1 -Bibliography` from the project folder.
The result is `build/main.pdf`. The two passes resolve the table of contents.

Bibliography is enabled in `sections/08-references.tex`. Use the bibliography recipe or `build.ps1 -Bibliography` after changing citations or bibliography records.
The numeric `unsrt` style is provisional: the brief does not mandate a citation style.

## Requirements and assumptions

The cached course briefing (see `sources/assignment-requirements.md`) reports:
English, 5,000–8,000 words, Times New Roman 11 pt, 1.5 line spacing;
submission requires BOTH Word and PDF. LaTeX PDF does not fulfil the Word requirement.
The original instructor handout has not yet been checked directly in this project.

User-specified margins: right 0.5 inch; left, top and bottom 1 inch.
Cover on physical page 1, without a printed number; contents on physical page 2,
numbered 2. Neither cover nor contents is listed in the contents.
Subsequent pages continue Arabic numbering with numbers centred in the footer.
A4 is a working assumption; the brief does not specify paper size or cover layout.
Heading sizes use the article class defaults; the body is 11 pt.
The draft may contain Russian while being developed; final submission must be English.

Local XeLaTeX path: `P:\MiKTeX\miktex\bin\x64\xelatex.exe`.
Package auto-installation is disabled in the build recipes.
Report monetary amounts in US dollars throughout. Express investments and total costs in US$ million and unit prices in US$/t. Use the published US-dollar equivalent where available. Otherwise convert at the official exchange rate on the announcement or valuation date, cite the rate and round to match the precision of the estimate.
