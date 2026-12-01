param([switch]$Bibliography)
$ErrorActionPreference = 'Stop'
$engine = 'P:\MiKTeX\miktex\bin\x64\xelatex.exe'
$bibtex = 'P:\MiKTeX\miktex\bin\x64\bibtex.exe'
if (-not (Test-Path -LiteralPath $engine)) { throw "XeLaTeX not found: $engine" }
Push-Location -LiteralPath $PSScriptRoot
try {
  New-Item -ItemType Directory -Path 'build' -Force | Out-Null
  function Invoke-XeLaTeX {
    & $engine --disable-installer -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 -output-directory=build main.tex
    if ($LASTEXITCODE -ne 0) { throw 'XeLaTeX failed. See build/main.log.' }
  }
  Invoke-XeLaTeX
  if ($Bibliography) {
    & $bibtex build/main
    if ($LASTEXITCODE -ne 0) { throw 'BibTeX failed.' }
    Invoke-XeLaTeX
  }
  Invoke-XeLaTeX
  Write-Host 'PDF: build/main.pdf'
} finally { Pop-Location }