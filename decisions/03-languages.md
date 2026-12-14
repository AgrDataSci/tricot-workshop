# How do we offer the workshop in other languages?

**Status:** proposed
**Sessions:** all, `fr/`, `es/`, `pt/`, `sw/`, `nb/`
**Tried in:** not yet

## Question

How the slides and site reach teams who work in French, Spanish, Portuguese, Swahili or Norwegian, without the translations drifting away from the English materials.

## Choice and why

- **Five languages.** Standard French (France), Latin American Spanish, Brazilian Portuguese and Swahili, decided 8 Dec 2026. Norwegian Bokmål followed on 14 Dec 2026, at the request of the INNOFORAGE team, for farmers and extension officers in Norway and Sweden who prefer to work in Norwegian. Its terms follow Norwegian Wikipedia and Norwegian variety trials, such as *målesort* for a check.
- **One folder per language.** `fr/`, `es/`, `pt/`, `sw/` and `nb/` mirror the English site, with the same file names. Each folder sets `lang`, so Quarto switches its own interface text. A language menu sits in the navbar. No extra tool is needed, so forks still render with `quarto preview`.
- **English stays the source.** Every translated file names its English source and the commit it came from (`source`, `source-commit`) and its state (`translation: draft` or `reviewed`). `script/translation-status.py` lists translations that are missing or behind.
- **Navbar.** The language menu is translated, but the other navbar labels stay in English on every page, because a single Quarto website has one navbar.
- **Words stay text.** Slides keep every word as markdown or SVG text. Figures drawn by the scripts in `script/` take their labels from a `LABELS` dictionary and write `figure.<lang>.svg`. Paper figures and data plots stay in English.
- **One glossary.** `translations/glossary.csv` fixes the key terms in all six languages. tricot, maniva and ClimMob are never translated and stay as written.
- **Review before use.** Claude drafts the translations. A person who knows the language and the context of the workshop reviews each deck before it is marked `reviewed`. Until then the language home page says the translation is a draft and that the English version prevails.
- **Reviewers.** Anyone who knows the language and the context of the workshop can review, one session or many. Almendra Cremaschi reviewed Spanish and Kauê de Sousa Portuguese. French, Swahili and Norwegian are open calls, in issues #108, #109 and #111. A reviewer sets `translation: reviewed` in the front matter of each file once it is checked.

## Alternatives

- babelquarto (rOpenSci) renders a multilingual Quarto website from `file.fr.qmd` files next to the English ones, with a button to switch languages <https://docs.ropensci.org/babelquarto/>. It needs R to render, so the publish workflow and every fork would depend on it. Worth a second look if the English navbar labels on translated pages become a problem.
- Machine translation in the browser. Free to maintain, but it breaks terms such as tricot and gives no reviewed version to cite.

## What we saw

Not yet tried in a workshop.

## When adapting

Add a language by copying a language folder, adding it to `_quarto.yml` and the language menu, and adding a column to the glossary. Pages not yet translated link to the English version, marked EN.

## References

Quarto website options for `lang` and `language` <https://quarto.org/docs/authoring/language.html>
