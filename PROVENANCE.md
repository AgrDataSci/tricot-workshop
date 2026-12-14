# Provenance

These materials organise about ten years of tricot teaching into one framework. This file records the two layers, the teaching they build on and the work done in this repository. The git history dates every change in the second layer.

## Background. Ten years of tricot teaching

Kauê de Sousa built the lessons, courses and training on the tricot approach and its analysis over about ten years. For six of those years he was employed at the University of Inland Norway (INN), Department of Agricultural Sciences, and seconded to Bioversity International. This teaching is the base of the workshop, both the design sessions and the Analyse track.

One part of it is published as a course in its own repository, [Analysis of experimental data from decentralized trials supported by citizen science](https://github.com/AgrDataSci/cb-tricot-analysis) (2021, updated 2024 and 2025), with recorded lectures. It maps to the Analyse track as follows.

| 2021 course | Analyse track |
|---|---|
| 02 Project-oriented workflow | 20 Setting up an analysis project |
| 04 Introduction to the Plackett-Luce model | 21 The Plackett-Luce model |
| 05 tricot rankings into Plackett-Luce rankings, 06 ClimMob in R | 22 From trial data to rankings |
| 07 Visualization and summary | 23 Which options, and which traits |
| 08 Plackett-Luce trees | 24 Who prefers what, and where |
| 03 Short introduction to R | Left out, the track is for people who already use R or Python |

Two course descriptions, first written in 2021, set out the plan for this teaching as courses suitable for credits. One covers product testing with users, the design side. The other covers data-driven experimental agriculture, the analysis side. They shaped the two audiences of the workshop and the [course description](course.qmd) of the full course for students.

The workshop also draws on work by others, credited where it is used.

| Material | Authors | Used in |
|---|---|---|
| [Product testing with users in agriculture and food](https://learn.climmob.net) (handbook) | Chase et al. (2026) | Self-study before the workshop, and background for every session |
| Figures from published papers and from the gosset vignettes | Their authors, cited on each slide | Sessions 02 to 19 |
| Photos | Their photographers, listed in [`assets/img/photos/CREDITS.md`](assets/img/photos/CREDITS.md) | All sessions |

## This repository. One framework, December 2026

This repository rebuilt, reorganised and extended that body of teaching into a coherent framework. The work was done in December 2026 by the authors in [`CITATION.cff`](CITATION.cff), with the support listed under Acknowledgements in the [README](README.md).

- **The workshop as a design process.** Sessions 01 to 19 follow the path from a reported problem to a trial design, organised around the teams' own cases, with working groups, their guides and worksheets, decision records 01 to 03 and an example agenda.
- **The Analyse track, sessions 20 to 25.** Rewritten from the 2021 outline in the maniva design, with
  - figures drawn by scripts in [`script/`](script/) from the tested use cases of tricot-analysis-workflows,
  - a Python route alongside R, using the maniva ports,
  - hands-on work on the use cases and their decision records, and on public trials in tricot-data,
  - session 25 on the Tricot menu of R-Instat.
- **Five languages.** French, Spanish, Portuguese, Swahili and Norwegian Bokmål for every session, with translated figures, a glossary and a status script ([decision record 03](decisions/03-languages.md)).
- **Support for facilitators.** Certificates of completion as an anonymous template, a photo credits register, slide patterns for reuse, and links from each session to the layers of maniva.

## Rights

Kauê de Sousa holds the rights to the background teaching as academic work, and licenses it under CC BY 4.0. INN and Bioversity International are credited as the institutions where it was developed. The work in this repository is under [CC BY 4.0](LICENSE). Material by others keeps the terms of its authors.
