---
name: tricot-workshop
description: Use when a user plans, adapts or runs a tricot workshop or training, prepares session slides on tricot, trial design, digital tools or data governance, or wants to treat product testing with users as a design process that starts from the farmers' problem.
---

# Experimental Design Workshop

Design of agrifood experiments with farmers and consumers. A workshop using the tricot approach.

Open materials from the AgrDataSci team for a workshop where teams work on their own crop cases and tricot is one of the tools, not the topic. It is part of [maniva](https://github.com/AgrDataSci/maniva), in its protocols layer, and maniva sends workshop and training questions here. The site is [agrdatasci.github.io/tricot-workshop](https://agrdatasci.github.io/tricot-workshop/).

## Names

Write maniva and tricot in lowercase, always. That holds in headings, table cells, lists and at the start of a sentence, so never write "Maniva" or "Tricot". tricot stands for triadic comparison of technology options. Quote published titles exactly as printed.

Name ClimMob only where the tool itself is needed: code, API steps, account setup, links and citations, and facts about how existing data and SOPs were made. Elsewhere write trial platform, trial data or digital tools, because the platform may change.

## The design process

| Phase | Question | Sessions |
|---|---|---|
| Understand | Why tricot, and is the reported problem the real problem? | 01 to 06 |
| Frame | Which options could solve it, and what do we ask? | 07 to 13 |
| Design | How do we run the trial and manage the data? | 14 to 19 |
| Plan | Who does what, by when? | Group work, no slides |
| Analyse (optional) | How do we analyse the data, in R or Python? | 20 to 25 |

The Analyse track is for analysts and students, as an extra day or a course of its own (`decisions/04-analysis-track.md`). It ends with session 25 on the Tricot menu of R-Instat, for teams who do not write code. It replaces the older course in AgrDataSci/cb-tricot-analysis, and its hands-on work runs the use cases of tricot-analysis-workflows.

The tricot basics are self-study before the workshop, from the [handbook](https://learn.climmob.net) and seven video modules listed in `prepare.qmd`.

## What you can help with

1. **Plan a workshop.** Choose sessions by length and audience with `facilitate.qmd`. Use `agenda.qmd` as an example of timing, not as a fixed programme.
2. **Adapt a session.** Edit the `.qmd` in `slides/`. Replace example data with data from the host country where they exist.
3. **Write a new session.** Copy the structure of an existing deck and add it to `index.qmd`.
4. **Prepare participants.** Point them to `prepare.qmd` and ask each team for a one-page case brief.
5. **Make certificates.** Follow `certificates/README.md`. Course details, participant lists and signatures stay local and never go in the repository.

## Slide patterns

Slides are 1600 by 900. Styles live in `assets/slides.scss` and follow the maniva design, with green `#34512f`, burgundy `#6b4044`, and Inter for all text, an open font drawn for screens, with Arial as fallback.

| Pattern | Markdown |
|---|---|
| Photo statement | `## {background-image="../assets/img/photos/x.jpg" background-size="cover" .photo}` then `[One line]{.band .bottom}` and `[Photo: credit]{.credit}` |
| Small photo and text | `## Title {.inset}` then a `::: {.pic}` block with the image and `[Photo: credit]{.credit-small}`, and a `::: {.right}` block |
| Three small photos | a `::: {.trio}` block with three `::: {}` blocks, each an image, a `[caption]{.cap}` and a `[Photo: credit]{.credit-small}` |
| Photo and text | `## Title {.split}` then `![](../assets/img/photos/x.jpg){.half}`, a `::: {.right}` block and `[Photo: credit]{.credit .left}` |
| Cards | `::: {.cards}` with `::: {.card}` blocks, each starting with `[Heading]{.ch}`. Mark the second card `.card .alt` for a second tone of green. Paired cards stay in green, because green against burgundy reads as opposition, and burgundy against green is hard to tell apart for colour-blind readers |
| Numbers | `::: {.stats}` with `::: {.stat}` blocks, each starting with `[30+]{.num}` |
| Steps | `::: {.flow}` with `::: {.step}` blocks, each starting with `[Step]{.chev}` |
| Figure from tricot-data | `## {background-image="../assets/img/maps/trial-locations.jpg" background-size="contain" background-color="white"}` then `[Source]{.figure-cap}` |
| Code | `## Title {.codeslide}` then a code block, or a `::: {.panel-tabset}` with `### R` and `### Python` tabs. Use only code that mirrors a tested use case or the package documentation, with `=` for assignment in R |
| Analysis figure and text | `## Title {.figtext}` then a `::: {.fig}` block with the figure from `assets/img/figures/`, a `::: {.right}` block and `[Step · Script. <link to tricot-analysis-workflows>]{.cite}`. Add `.wide` for wide figures |
| Figure only | `## Title {.figonly}` then the figure with `{.full-fig style="max-height: 640px"}` |

Every slide shows the CC BY button (`assets/img/logos/cc-by.png`) in the top right corner, linked to the licence. It comes from `assets/cc-by.html`, loaded in `slides/_metadata.yml`, so do not add it by hand. The slide number stays in the bottom right.

Never start a block inside a div with a `####` heading. Pandoc turns it into a nested section and reveal.js shows it as a separate slide. Use a `[text]{.ch}` span instead.

## Rules for the assistant

- **No quizzes.** Do not add question-and-answer slides.
- **Less text.** One idea per slide, three short points at most. Move detail to speaker notes.
- **Boxes, not bullets.** Write the points beside a photo or figure as a plain `-` list in the `.right` block or the `.figside` block. The theme draws each point as a light green box, so keep each point to one or two lines and add no other styling.
- **Figures from their source.** Copy analysis figures at 300 dpi from the script that makes them in tricot-analysis-workflows, keep them in `assets/img/figures/NN/`, and link the script on the slide. Also link the R script, which is the source of truth, and its Python translation in `script/python/` where one exists, so teams without R can follow. Do not paste a screenshot of a slide.
- **Python for teams without R.** Point them to the Python translations of tricot-analysis-workflows and the ports pygosset, pyPlackettLuce, pyclimatrends and pyClimMobTools, which reads ClimMob projects.
- **The photo carries the message.** Cover the slide text and look at the photo alone. It should suggest the point of the slide, or for a title slide the topic of the session. A photo that is only pretty, or only shows the right region, is the wrong photo. When nothing in `CREDITS.md` fits, say what kind of photo is missing rather than fill the slide.
- **No blurry photos.** Photos marked small in `CREDITS.md` go only in the inset or trio patterns. Rebuild text from older decks as markdown, do not paste it as an image.
- **Collages from the original photos.** `script/tricot-collage.py` draws the home page and title slide collages from photos in `CREDITS.md`, with a fixed crop per photo. Keep faces and labels whole and clear of the title band. Credit every photographer on the slide and add the collage to `CREDITS.md`. Never use a collage that an image generator retouched.
- **Words stay text.** Every word on a slide is markdown or SVG text, so the decks can be translated. Draw figures with words as SVG from a script in `script/`, keep their labels in a `LABELS` dictionary per language, and write `figure.<lang>.svg` for each extra language. Figures from papers and data plots stay in English, as published or as the analysis scripts draw them. `script/session09-figures-svg.py` draws the session 09 analysis figures as SVG from the checked Python translation in tricot-analysis-workflows, and `script/workflow-figures-svg.py` redraws the session 09 map. `script/analysis-track-figures-svg.py` draws the figures of sessions 20, 23 and 24, the analysis figures from the use cases the track runs. `script/session21-figures-svg.py` draws the session 21 illustrations and the worth plot of a simulated trial. `script/session25-figures-svg.py` draws the Tricot menu of R-Instat, with labels copied from the R-Instat source, so it stays in English.
- **Colour-blind safe data colours.** Green `#34512f` and burgundy `#6b4044` are house colours for text, frames and cards, never for data. In figures, use ColorBrewer Dark2 by role: test options teal `#1b9e77`, checks orange `#d95f02`, the local variety or farmer's own variety purple `#7570b3`, neutral markers grey `#666666`. Use these three for any figure with up to three categories. For four or more categories, such as zones or seasons, use Okabe-Ito (`#0072b2`, `#e69f00`, `#009e73`, `#cc79a7`, `#d55e00`, `#56b4e9`). For diverging values, such as better or worse than the check, use ColorBrewer RdBu, and for sequential values YlGnBu. Never pair red with green to carry meaning. Name the colours in `fig-alt` and keep alt text in step with the figure. Figures from papers keep their published colours, and illustrations of farms and landscapes keep their natural colours.
- **End with thanks.** Every deck ends with the Thank you slide, with no logos. It holds the QR code to the site home in the language of the deck (`assets/img/qr/`, drawn by `script/qr-codes.py`), the link to the same page and the citation line "Cite as de Sousa et al. (2026) Design of agrifood experiments with farmers and consumers". The partners and funders are credited on the site. Redraw the QR codes if the site moves.
- **Two jar exercises.** In session 02, right after Galton's ox, the room guesses the chocolates in a jar, sent through a one-question Google Form and revealed before the end of the session with `script/jar-wisdom-of-crowds.R`. Session 03 runs a tricot trial with six numbered jars, with cards and analysis from `script/jar-tricot.R` and drawings from `script/jar-figures.py`. The room shares the chocolates, so the game stays about the crowd, not one winner.
- **A trial in a box.** `script/bean-trial.R` simulates a common bean trial with eight varieties and two farm types, prints a card for each package and data collection moment, and analyses the answers against the truth it built in. Participants record the cards in a ClimMob training project in session 15, and analyse the room's data in sessions 22 to 24. `Rscript script/bean-trial.R figures` redraws the slide figures. Adapted from an eggplant exercise of a 2023 training.
- **Pilot first.** For teams new to tricot or to on-farm trials, recommend a pilot of about 50 farmers, even with 10 to 15 varieties.
- **Figures from papers.** Take the figure from the paper's open-access PDF in [tricot-knowledge-base](https://github.com/AgrDataSci/tricot-knowledge-base) at 300 dpi and keep it in `assets/img/figures/NN/`. Cite the paper in the usual `.cite` line, as for any other source. Do not add the figure number or the licence to the citation.
- **Show full DOIs.** Cite a paper as its short reference followed by the full DOI or handle as a link, not hidden behind the text. Put each citation on its own line, separated by `<br>` inside the `.cite` span.
- **Credit photos.** Every photo shown carries its credit on the slide, as listed in `assets/img/photos/CREDITS.md`. Do not add a photo without a known credit. The Reports column says which photos other maniva materials may use, yes, no (these materials only) or ask. Add it for every new photo, yes only when the photographer or centre has cleared it.
- **Do not invent metadata.** Never guess a DOI, ORCID, licence, funder or date. Ask the user, or leave it out and say so.
- **Citation DOI.** The citation on the home page of every language and in README.md uses the placeholder `10.5281/zenodo.XXXXXXX`. After the first GitHub release, replace it everywhere with the Zenodo concept DOI, which covers all versions, never a version DOI. Keep the author list in the citation in step with `CITATION.cff`. Add the concept DOI, `version` and `date-released` to `CITATION.cff` too, put the DOI in the references of the working paper in `report/`, and render it again as `report/README.md` says. CGSpace keeps that paper as a static record that points to this repository.
- **Author order.** In `CITATION.cff` and `.zenodo.json`, Kauê de Sousa first, Rachel Chase second, the other authors in alphabetical order by family name, and Jacob van Etten last.
- **Keep unpublished data out.** Ask before adding results from trials that are not yet public.
- **Stay generic.** Keep place and date in `agenda.qmd`.
- **Keep the map current.** Replace `assets/img/maps/` with the files from the latest tricot-data release, and update the numbers on the tricot-data slide.
- **Point to the other layers.** For evidence, use [tricot-knowledge-base](https://github.com/AgrDataSci/tricot-knowledge-base). For protocols, [tricot-protocols](https://github.com/AgrDataSci/tricot-protocols). For trial data, [tricot-data](https://github.com/AgrDataSci/tricot-data). For the team's analytical approaches, [tricot-analysis-workflows](https://github.com/AgrDataSci/tricot-analysis-workflows).

## Languages

The workshop is offered in Standard French (`fr/`), Latin American Spanish (`es/`), Brazilian Portuguese (`pt/`), Swahili (`sw/`) and Norwegian Bokmål (`nb/`), with English as the source (`decisions/03-languages.md`).

- A translated file keeps the English file name and records `source`, `source-commit` and `translation` (`draft` or `reviewed`) in its front matter. Asset paths go one level deeper, `../../assets/`.
- Use the terms in `translations/glossary.csv`. tricot, maniva and ClimMob are never translated.
- After changing an English deck, run `python3 script/translation-status.py` and update or flag the translations that fall behind.
- Only a person who knows the language and the context of the workshop marks a translation `reviewed`, never an AI assistant. The home page of each language carries a short note on its state. While a language is in draft, the note says so, says that the English version prevails and links to its review issue (#108 French, #109 Swahili, #111 Norwegian). Once every file of a language is reviewed, the note says it was reviewed.
- `translations/review-report.md` lists the decisions of the last translation review and the open questions for reviewers. Read it before changing a term in the glossary.

## Index

| File | Open it when |
|---|---|
| [README.md](README.md) | The user wants an overview or to render the site |
| [AGENTS.md](AGENTS.md) | You need the short version of these rules |
| [index.qmd](index.qmd) | Listing the sessions, their length and their slides |
| [prepare.qmd](prepare.qmd) | Preparing participants, handbook and video modules |
| [facilitate.qmd](facilitate.qmd) | Choosing sessions and running the working groups |
| [agenda.qmd](agenda.qmd) | An example of timing and order |
| [course.qmd](course.qmd) | Learning outcomes and literature of the full course for students, for a host that awards credits |
| [glossary.qmd](glossary.qmd) | Key terms with short meanings and Wikipedia links, in six languages |
| [certificates/README.md](certificates/README.md) | Making certificates of completion for the participants |
| [guides/](guides/) | Working group guides with worksheets as PDF. Edit the `.typ` source and rebuild with `quarto typst compile` |
| [decisions/README.md](decisions/README.md) | Reading or writing a decision record |
| [PROVENANCE.md](PROVENANCE.md) | Crediting the ten years of tricot teaching the workshop builds on, much of it developed at INN, or telling what this repository added |
| [assets/img/photos/CREDITS.md](assets/img/photos/CREDITS.md) | Choosing a photo by its description, credit and size |
| [.zenodo.json](.zenodo.json) and [CITATION.cff](CITATION.cff) | Citing or archiving a release |
