# Design of agrifood experiments with farmers and consumers

## Key highlights

- **One framework for ten years of teaching.** The materials organise about ten years of tricot teaching at the University of Inland Norway and Bioversity International into one workshop and one course.
- **25 sessions, about 15 hours.** The sessions run in five parts, from the problem users report to an experimental design, a data plan and the analysis of tricot data, with 305 slides and speaker notes.
- **Six languages.** Every session exists in English, French, Spanish, Portuguese, Swahili and Norwegian Bokmål.
- **Open and living.** Text, slides and code are under CC BY 4.0 on GitHub, where the materials improve after each workshop. This paper is a fixed description of them.
- **Ready for credits.** The same sessions run as a master's or PhD course, with learning outcomes, assessment and literature.

## Background

New crop varieties, food products and farming practices succeed when they fit the people who use them, in the places and conditions where they use them. Trials on research stations miss much of that diversity. Decentralised trials put the products in the hands of farmers and consumers, and the tricot approach makes them possible at scale (van Etten et al. 2019). tricot stands for triadic comparison of technology options. Each participant tests three options from a larger set and ranks them, and the rankings of many participants combine into one ranking of all options.

Teams that start a tricot trial often know the method but struggle with what comes before it. The problem users report is not always the problem to test, and a trial designed around the wrong question returns clean data that answer nothing. The handbook *Product testing with users in agriculture and food* covers the ten steps of a tricot trial (Chase et al. 2026). This workshop adds the design process around those steps, with time for each team to work on its own case.

## Objective

This paper describes the open materials of the Experimental Design Workshop, what they hold, who they serve and how to use them, and points to the repository where the current version lives.

## What the materials hold

The workshop treats product testing with users as a design process. Teams bring their own case studies. They identify and frame the problem, explore how tricot can address it, and leave with an experimental design and a data plan. An optional track takes analysts and students from trial data to results they can defend, in R or Python.

| Part | Sessions | Content |
|---|---|---|
| Understand | 01 to 06 | Participation in crop improvement, the tricot approach, lessons learned, reframing the problem, a tasting exercise |
| Frame | 07 to 13 | Results and decisions, what tricot can test, defining the trial, exploring the solution space, budgets |
| Design | 14 to 19 | Trial design on a digital platform, data standards and governance, the on-farm testing commons, an evaluation exercise |
| Analyse | 20 to 25 | A project-oriented workflow, the Plackett-Luce model, rankings from trial data, options and traits, user groups, R-Instat |
| Plan | No slides | An action plan for each case, who does what, by when and with which support |

*Table 1. The five parts of the workshop. The sessions are building blocks that a facilitator picks and orders to fit the audience.*

### Sessions and support

Each session is a slide deck with speaker notes, 305 slides in all, and the sessions add up to about 15 hours. Beside the slides, the materials hold a self-study guide for before the workshop, a facilitation guide, an example agenda, a course description, worksheets and guides for the two working group sessions, a glossary and a template for certificates of completion. Live exercises run in the room, such as a tasting, a guessing game with a jar of chocolates, a small tricot trial with six jars and a simulated bean trial that participants record on a trial platform and analyse later in the workshop, with the scripts that analyse what participants answer.

### Languages

English is the source. French, Spanish, Portuguese, Swahili and Norwegian Bokmål translations cover every session, with translated figures and a shared glossary. The Norwegian version serves farmers, extension officers and students in Norway and Sweden. A script tracks which translation follows the latest English text, and only people who know the language and the context mark a translation as reviewed.

### Photos and figures

The 192 photos show farmers, trials and workshops in Africa, Asia, Latin America and Europe. Each carries its credit on the slide that shows it and in a photo register. The repository keeps 21 scripts that draw the figures and the exercise materials and check the translations, so every figure can be redrawn or translated.

## How to use the materials

- **Run a workshop.** Pick the sessions that fit, follow the facilitation guide and adapt the example agenda. The slides open in a web browser, with no installation.
- **Teach a course.** The course description sets out a one or two week course suitable for credits in a master's or PhD programme, or two credit courses, one on product testing with users and one on data-driven experimental agriculture.
- **Ask an AI assistant.** The repository carries instructions for AI assistants. Paste its link into an assistant with web access and ask a question in your own words, such as how to plan a two-day workshop on an on-farm bean trial.
- **Adapt them.** The slides are Quarto files. Fork the repository, change what you need and credit the source.

## Where the materials live

The materials change after each workshop, while a record on CGSpace stays fixed. The GitHub repository is the permanent home of the materials, and its front page always links to the website, wherever the website is hosted.

- **Repository.** <https://github.com/AgrDataSci/tricot-workshop>
- **Website with the slides.** <https://agrdatasci.github.io/tricot-workshop/>
- **Archived releases.** Each release on GitHub is archived on Zenodo. The DOI <https://doi.org/10.5281/zenodo.25187816> covers every version and always resolves to the latest one.

The workshop is part of maniva, an open commons for agricultural research (de Sousa et al. 2026). Its layers give the evidence, protocols, trial data and analysis workflows that the sessions point to.

## Limitations and next steps

The French, Swahili and Norwegian translations await review and will follow in a release patch. Anyone who knows the language and the context of the workshop can help, through the issues of the repository. The photos keep the rights of their photographers and are not covered by the licence of the text.

## References

- Chase R et al. 2026. Product testing with users in agriculture and food. Bioversity International. https://doi.org/10.5281/zenodo.20042955
- de Sousa K, Chase R, Angudubo S, Cremaschi A, Laporte M-A, Steinke J, Teeken B, van Etten J. 2026. Design of agrifood experiments with farmers and consumers. A workshop using the tricot approach. Zenodo. https://doi.org/10.5281/zenodo.25187816
- de Sousa K, Laporte M-A, Youngberg B, Cremaschi A, Chase R, Rouard M, Guignon V, van Etten J. 2026. maniva. An open commons for agricultural research. Version 1.0.0. Zenodo. https://doi.org/10.5281/zenodo.24011051
- van Etten J, Beza E, Calderer L, van Duijvendijk K, Fadda C, Fantahun B, Kidane YG, van de Gevel J, Gupta A, Mengistu DK, Kiambi D, Mathur PN, Mercado L, Mittra S, Mollel MJ, Rosas JC, Steinke J, Suchini JG, Zimmerer KS. 2019. First experiences with a novel farmer citizen science approach. Crowdsourcing participatory variety selection through on-farm triadic comparisons of technologies (tricot). Experimental Agriculture 55(S1): 275–296. https://doi.org/10.1017/S0014479716000739
