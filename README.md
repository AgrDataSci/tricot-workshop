<!-- badges: start -->
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25187816.svg)](https://doi.org/10.5281/zenodo.25187816)
[![License](https://img.shields.io/badge/license-CC%20BY%204.0-blue.svg)](https://creativecommons.org/licenses/by/4.0/)
[![ProjStatus](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![Lifecycle](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![Publish site](https://github.com/AgrDataSci/tricot-workshop/actions/workflows/publish.yml/badge.svg)](https://github.com/AgrDataSci/tricot-workshop/actions/workflows/publish.yml)
[![Site](https://img.shields.io/badge/site-slides%20and%20materials-34512f.svg)](https://agrdatasci.github.io/tricot-workshop/)
[![Part of maniva](https://img.shields.io/badge/part%20of-maniva-6b4044.svg)](https://agrdatasci.github.io/maniva/)
<!-- badges: end -->

<img src="assets/img/maniva/maniva-logo-horizontal.svg" alt="maniva" height="48">

# Experimental Design Workshop

Design of agrifood experiments with farmers and consumers. A workshop using the tricot approach.

Open materials for a workshop that treats product testing with users as a design process. Teams bring their own case studies. They identify and frame the problem, explore how tricot can address it, and leave with an experimental design and a data plan.

**Site and slides** [agrdatasci.github.io/tricot-workshop](https://agrdatasci.github.io/tricot-workshop/)

![Collage of five photos, a market from above, farmers with amaranth in Benin, a walk in a rice field in Colombia, a farmer and an enumerator in Tanzania, and farmers reading their results in Honduras](assets/img/photos/tricot-collage.jpg)
<sub>Photos: Krishnasis Ghosh, Neil Palmer, Jonathan Steinke</sub>

## Use it

You need no installation and no code.

1. Copy the maniva link.
   ```text
   https://github.com/AgrDataSci/maniva
   ```
2. Paste it into Claude or ChatGPT, on the website or the phone app. These are the assistants we test maniva with. Gemini and Copilot give weaker answers for now, and others such as DeepSeek are untested. If you try one, [tell us how it went](https://forms.gle/iJqjqCWhWVify6mH6).
3. Ask your question in your own words, for example "Help me plan a two-day workshop on designing an on-farm bean trial with farmers."

The assistant picks the sessions that fit, drafts an agenda and points to the slides on the site. To keep the answer to the workshop materials, paste this repository's link instead, `https://github.com/AgrDataSci/tricot-workshop`. The [glossary](https://github.com/AgrDataSci/maniva/blob/main/GLOSSARY.md) explains words such as tricot and ClimMob.

**AI assistants.** Read [`AGENTS.md`](AGENTS.md), then [`SKILL.md`](SKILL.md).

---

*The rest of this page is for people who work with the files and code directly.*

## What is here

| Path | Content |
|---|---|
| `slides/` | 25 session decks in Quarto reveal.js, one `.qmd` per session |
| `PROVENANCE.md` | The ten years of teaching the materials build on, and the work done in this repository |
| `index.qmd` | The sessions, grouped by phase |
| `prepare.qmd` | Self-study before the workshop, handbook and video modules |
| `facilitate.qmd` | How to adapt the programme and run the group sessions |
| `agenda.qmd` | Example agenda to adapt, with timing and order of the sessions |
| `course.qmd` | Course description of the full course for students, with learning outcomes, suitable for credits |
| `glossary.qmd` | Key terms used in the sessions, paraphrased, with links to Wikipedia in each language |
| `assets/img/photos/` | Photos, with credits in [`CREDITS.md`](assets/img/photos/CREDITS.md) |
| `assets/img/figures/` | Figures by session. Figures with words are SVG drawn by the scripts in `script/` |
| `assets/img/maps/` | Trial map and growth curve from [tricot-data](https://github.com/AgrDataSci/tricot-data), CC0 |
| `assets/img/maniva/` | The maniva logo, CC BY 4.0, rights held by IPGRI (Bioversity International) |
| `certificates/` | Blank certificate of completion and the script that fills it, see its [README](certificates/README.md) |
| `decisions/` | Why the workshop is built the way it is |

## Use it for your workshop

1. Fork the repository.
2. Choose the sessions, see [run a workshop](https://agrdatasci.github.io/tricot-workshop/facilitate.html).
3. Replace the example agenda with yours, and the example data with data from the host country.
4. Push. The GitHub Action renders the site and publishes it to GitHub Pages. In the fork, set Settings, Pages, Source to GitHub Actions once.

## Cite and archive

> de Sousa K, Chase R, Angudubo S, Cremaschi A, Laporte M-A, Steinke J, Teeken B, van Etten J (2026). Design of agrifood experiments with farmers and consumers. A workshop using the tricot approach. Zenodo. [doi:10.5281/zenodo.25187816](https://doi.org/10.5281/zenodo.25187816)

Citation metadata are in [`CITATION.cff`](CITATION.cff) and [`.zenodo.json`](.zenodo.json). A GitHub release archived on Zenodo gives the materials a DOI.

## Render locally

Install [Quarto](https://quarto.org) and run

```
quarto preview
```

## Write slides

- Short. One idea per slide, three short points at most, shown as boxes.
- Photos first. Use the patterns in existing decks, a full-bleed photo with one line of text, or a photo on the left with short content on the right.
- Credit every photo on the slide that shows it.
- Speaker notes go in `::: notes` blocks.
- Write tricot and maniva in lowercase, always.

## Acknowledgements

These materials are developed by the Alliance of Bioversity International and CIAT, the University of Inland Norway (INN) and the International Institute of Tropical Agriculture (IITA), with support from the 1000FARMS project, funded by the Gates Foundation (INV-031561) and by the Kingdom of Norway through the Global Crop Diversity Trust under BOLD project WP3 and WP7 (CONT-1773).

The materials bring earlier tricot courses and trainings, developed at the University of Inland Norway and Bioversity International, into one framework. The Analyse track builds on the course [Analysis of experimental data from decentralized trials supported by citizen science](https://github.com/AgrDataSci/cb-tricot-analysis). [`PROVENANCE.md`](PROVENANCE.md) records the sources and the work done in this repository.

<img src="assets/img/logos/alliance.svg" alt="Alliance of Bioversity International and CIAT, CGIAR" height="44"> <img src="assets/img/logos/inn-vertical.png" alt="Universitetet i Innlandet, University of Inland Norway" height="52"> <img src="assets/img/logos/iita.svg" alt="International Institute of Tropical Agriculture (IITA)" height="44"> <img src="assets/img/logos/gates-foundation.png" alt="Gates Foundation" height="36"> <img src="assets/img/logos/norway.png" alt="Norway" height="28"> <img src="assets/img/logos/crop-trust.png" alt="Crop Trust" height="40">

## Licence

Text and slides are under [CC BY 4.0](LICENSE). The maniva logo is CC BY 4.0, rights held by IPGRI (Bioversity International). Photos keep the rights of their authors and are listed in [`assets/img/photos/CREDITS.md`](assets/img/photos/CREDITS.md). Photos marked yes under Reports in that file are cleared for other open materials of the maniva suite, such as reports made with maniva-reports. Ask the photographer or the centre before using a photo marked ask.

## An open commons for agricultural research

This repository belongs to [maniva](https://github.com/AgrDataSci/maniva), the AgrDataSci open commons for agricultural research, and follows its design. It sits in the protocols layer, and the maniva skill sends workshop and training questions here. The sessions draw on every layer, and analysis sessions link each figure to its R script and, where one exists, the Python translation checked against R. Colours and logo come from the [maniva site](https://agrdatasci.github.io/maniva/). Data colours in figures are colour-blind safe, ColorBrewer Dark2 by role (options teal, checks orange, local variety purple) and Okabe-Ito for four or more categories, as set out in `SKILL.md`. Slides use Inter. The map of trial sites comes from tricot-data and should be refreshed with each data release. The handbook, [Product testing with users in agriculture and food](https://learn.climmob.net), holds the background for every session.
