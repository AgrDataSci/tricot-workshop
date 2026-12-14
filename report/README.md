# Working paper for CGSpace

A short working paper that describes the workshop materials and points to this repository, for CGSpace. CGSpace keeps a fixed file, while the materials change after each workshop, so the paper names the repository as their permanent home.

The paper follows the working paper type of [maniva-reports](https://github.com/AgrDataSci/maniva-reports), with the cgiar theme.

| File | Holds |
|---|---|
| `report.yml` | Title, authors, logos, citation, acknowledgements and the AI statement |
| `content/report.md` | The text |
| `output/` | The PDF for CGSpace, the Word file for comments and the machine-readable summary |

## Render

Clone maniva-reports next to this repository, then run from the root of this repository

```bash
MANIVA_REPORTS=../maniva-reports python3 ../maniva-reports/script/render.py report
MANIVA_REPORTS=../maniva-reports python3 ../maniva-reports/tests/check-report.py report
```

The renderer needs the Python packages markdown and pyyaml, Google Chrome or Chromium for the PDF and pandoc for the Word file.

## Status

Draft for review by the authors. The counts in the text come from the files of this repository on 14 December 2026. After the first GitHub release, add the Zenodo concept DOI to the reference of the workshop in `content/report.md`, set `approved: true` in `report.yml` once the authors approve the text, render again and deposit the PDF on CGSpace. Put the CGSpace handle in `colophon.handle` when CGSpace issues it.
