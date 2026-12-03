# RUSAL’s minority investment in Hebei Wenfeng New Materials

*Entry mode choice and alumina supply security · International Business Strategy · 2026*

**[Read the case study (PDF)](https://krepillah.github.io/RUSAL-international-business-strategy/report.pdf)** | [Word edition](report.docx)

Why would an aluminium producer buy 30% of a Chinese refinery when it could already buy alumina on the market? This case follows RUSAL from the 2022 supply disruption through its investment in Hebei Wenfeng and the first full year of reported results. It examines what ownership added to a supply contract and how much the published figures can tell us about deliveries to individual smelters.

## The supply problem in one figure

![RUSAL’s attributable alumina output exceeded estimated smelter requirements in 2021 and fell short in 2022 and 2023. Full-year and first-half figures are shown separately.](figures/alumina-balance-preview.png)

RUSAL went from an estimated surplus of 0.78 million tonnes in 2021 to a shortfall of 1.72 million tonnes in 2022. The calculation assumes two tonnes of alumina per tonne of primary aluminium. It gives a sense of the purchasing problem facing the group. Actual deliveries to each smelter are a separate question. [Figure source](figures/alumina-balance.tex) · [Underlying data](data/alumina-context.csv)

## Read the case

| Section | Question |
| --- | --- |
| 1 · [Strategic context](sections/02-strategic-context.tex) | How much alumina did RUSAL need to replace? |
| 2 · [China and Hebei Wenfeng](sections/03-china.tex) | Why was this refinery a credible source for Siberian smelters? |
| 3 · [Entry mode and ownership](sections/04-entry-mode.tex) | What could a 30% stake secure that a supply contract might leave open? |
| 4 · [Outcomes and limitations](sections/05-outcomes.tex) | How much alumina did Wenfeng contribute, and what can be inferred about cost and reliability? |
| 5 · [Strategic implications](sections/06-strategic-implications.tex) | When is it worth committing capital to a supplier? |

[Introduction](sections/01-introduction.tex) · [Conclusion](sections/07-conclusion.tex) · [Bibliography and source links](references.bib)

## Build the PDF

Use XeLaTeX, BibTeX and the Times New Roman font. On the project’s Windows setup, open [main.tex](main.tex) in VS Code and select the LaTeX Workshop recipe **XeLaTeX + BibTeX + XeLaTeX x2**. The equivalent PowerShell command from the project folder is:

```powershell
.\build.ps1 -Bibliography
```

The PDF is written to `build/main.pdf`. The [build script](build.ps1) and [VS Code settings](.vscode/settings.json) use a local MiKTeX installation. On another computer with the TeX executables on the path, create a `build` directory and run these commands from the repository root:

```sh
xelatex -halt-on-error -output-directory=build main.tex
bibtex build/main
xelatex -halt-on-error -output-directory=build main.tex
xelatex -halt-on-error -output-directory=build main.tex
```

## Project guide

| Location | Contents |
| --- | --- |
| [main.tex](main.tex) · [preamble.tex](preamble.tex) | Document order, typography, margins and page numbering |
| [frontmatter/](frontmatter/) · [metadata.tex](metadata.tex) | Cover layout and title-page fields |
| [sections/](sections/) | Report text in reading order |
| [figures/](figures/) | Seven figures, their shared settings and this page’s chart preview |
| [tables/](tables/) | Entry-mode comparison and a pointer to the investment comparison |
| [data/](data/) | Production, purchasing and price data for the opening figures |
| [sources/](sources/) · [references.bib](references.bib) | Assignment requirements and the evidence cited in the report |
| [.vscode/](.vscode/) · [build/](build/) | Editor recipes and local compilation output |

[MIT licence](LICENSE)
