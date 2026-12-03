# Building in VS Code

[settings.json](settings.json) defines two LaTeX Workshop recipes. Choose **XeLaTeX + BibTeX + XeLaTeX x2** for a complete build with references. **XeLaTeX (two passes)** is useful for layout changes once the bibliography has been built.

Open [main.tex](../main.tex) and run **LaTeX Workshop: Build with recipe** from the Command Palette. The local configuration points to MiKTeX on drive P. See the [build instructions](../README.md#build-the-pdf) for commands that use the executables on your path.
