# Where does the in-depth analysis of tricot data go?

**Status:** proposed
**Sessions:** `slides/20-analysis-project-setup.qmd` to `slides/25-analysis-in-r-instat.qmd`
**Tried in:** not yet tried. The outline comes from the course in AgrDataSci/cb-tricot-analysis, developed by Kauê de Sousa in 2021 at the University of Inland Norway (INN) while seconded to Bioversity International, and updated in 2024 and 2025. See [`PROVENANCE.md`](../PROVENANCE.md)

## Question

The workshop is a design process, and session 07 gives everyone a short view of the analysis. Analysts, data managers and students need more. Should that depth sit in a separate course, or in this workshop?

## Choice and why

An optional Analyse track of six sessions in these materials, 20 to 25, which replaces the older course in AgrDataSci/cb-tricot-analysis. The materials serve two audiences. Mid-career professionals, such as teams of national agricultural research systems, take two independent workshops, design first and the Analyse workshop after their first trial. Students with one or two weeks to learn take one full course, design first and analysis after, on trials from tricot-data.

- People learn the analysis once they have run a trial and hold their own data. That is the experience of teaching since 2021, when the analysis ran as a course of its own and the introduction to tricot as separate slide decks. A full course with both works for students who can set the time aside.

- One set of materials to keep current, in one design, with the same translations, certificates and site.
- The hands-on work runs the use cases of tricot-analysis-workflows, which are tested and carry a Python translation checked against R. The slides hold no code that is not tested elsewhere, except short examples that mirror the use cases and the package documentation.
- Data come from ClimMob, from tricot-data or from the synthetic data of each use case, so the track no longer ships its own copies of trial data.
- The order of the older course is kept, from a project-oriented workflow to the Plackett-Luce model, rankings from ClimMob data, summaries and Plackett-Luce trees. The short introduction to R is left out, because the track is for people who already work in R or Python.

## Alternatives

- **Keep the separate course in its own repository.** Two sets of materials to keep current. Two independent workshops give the same separation from one set.
- **The analysis inside the four days.** Too much for one week in most rooms, and teams have no data of their own yet.
- **Analysis only in session 07.** Enough for managers, breeders and farmers. Leave the track out.

## What we saw

To be filled after the first run of the track.

## When adapting

- Run the track after the team's first trial, so they analyse their own data. The example agenda has the Analyse workshop, one day and an optional day on the team's own trial, and the full course for students, one week and an optional week for a project.
- In the full course, use trials from tricot-data. Students have no trial of their own. The host adds the credits and the assessment.
- Ask participants to install R or Python before the first session.
- Replace the synthetic data with a trial of the host country in tricot-data, where one exists.

## References

- Turner H.L., van Etten J., Firth D., Kosmidis I. (2020) Modelling rankings in R. The PlackettLuce package. Computational Statistics. [doi:10.1007/s00180-020-00959-3](https://doi.org/10.1007/s00180-020-00959-3)
- van Etten J. et al. (2019) Crop variety management for climate adaptation supported by citizen science. PNAS. [doi:10.1073/pnas.1813720116](https://doi.org/10.1073/pnas.1813720116)
- de Sousa K. et al. (2024) The tricot approach. An agile framework for decentralized on-farm testing supported by citizen science. A retrospective. Agronomy for Sustainable Development. [doi:10.1007/s13593-023-00937-1](https://doi.org/10.1007/s13593-023-00937-1)
