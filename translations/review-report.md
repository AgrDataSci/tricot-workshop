# Translation review, December 2026

A targeted round on the French, Spanish, Portuguese and Swahili materials, after the multilingual review brief of 12 December 2026. Base: main at `11a9d39`. All translations stay `translation: draft` until a person who knows the language and the context reviews them. Anyone who knows the language and the context can review. Spanish and Portuguese are reviewed, French and Swahili are open calls in issues #108 and #109.

**Status, 13 December 2026.** Almendra reviewed es and Kauê de Sousa reviewed pt, so both are marked `translation: reviewed`. fr and sw stay `draft` and follow in a release patch.

## Scope

Decided by the owner before the round.

- **Targeted, not line by line.** Approved Portuguese titles and terms, glossary fixes, the semantic fixes the brief lists for each language, landing pages, agendas, deck titles that match them, and the room guides. The decks were not revised line by line.
- **Crop rooms become working groups by crop** in all four languages and, in a second step, in English too.
- **Commons stays** (communs, comunes, bens comuns, rasilimali za pamoja), as the maniva concept.
- **Kiswahili changes applied now** and listed below for the Swahili reviewers.

## Decisions and changes

### Glossary (`translations/glossary.csv`)

| Row | Change |
|---|---|
| Design of agrifood experiments with farmers and consumers | pt Planejamento de experimentos agroalimentares com agricultores e consumidores. Note gives the pt subtitle, Uma oficina com a abordagem tricot |
| Experimental Design Workshop | pt stays Oficina de Delineamento Experimental. Note says the short name and the full title differ on purpose |
| Design (phase 3) | pt Estruturar. Note separates Estruturar, planejamento do ensaio and delineamento experimental |
| Analyse | Note corrected to sessions 20 to 25 |
| personal identifiable information | Corrected to personally identifiable information (PII) |
| crop room, now working group by crop | groupe de travail par culture, grupo de trabajo por cultivo, grupo de trabalho por cultura, kikundi cha kazi kwa zao |
| task group approach | fr approche par groupes de tâches |
| breeding, breeding network, breeder | sw uboreshaji wa kijenetiki wa mazao, mtandao wa uboreshaji wa mazao, mtaalamu wa uboreshaji wa mazao. Seed production is uzalishaji wa mbegu |
| check (benchmark) | sw chaguo la marejeo, aina ya marejeo for a check variety. Kigezo means criterion |
| variety | Note, sw aina ya zao where aina alone is ambiguous |
| 14 new rows | Candidates from section 4 of the brief, from experimental design to standard operating procedure, each marked as a candidate pending native review |

### Portuguese

Approved by the owner.

- Full title Planejamento de experimentos agroalimentares com agricultores e consumidores, subtitle Uma oficina com a abordagem tricot, short title Oficina de Delineamento Experimental, unchanged.
- The Design phase is Estruturar on the landing page, in session 01 and in the agenda (Escolher e estruturar).
- Each occurrence of delineamento, delinear and concepção was read in context. Broad planning became planejamento, statistical design kept delineamento.

| Before | After | Where |
|---|---|---|
| Delineamento do ensaio no ClimMob | Planejamento do ensaio no ClimMob | Session 15 title, landing page, agenda, session 21 citation |
| ClimMob avançado, delineamento e operação | ClimMob avançado, planejamento e operação | Session 16 title, landing page, agenda |
| processo de concepção | processo de planejamento | Session 01 on the landing page |
| Oficina de delineamento | Oficina de planejamento | Design workshop tab of the agenda |
| DELINEAMENTO (first phase of the tricot workflow) | PLANEJAMENTO | `03/tricot-workflow.pt.svg`, from `script/tricot-workflow.py` |
| Delineamento em blocos incompletos, Duas raízes do delineamento experimental, padrões de delineamento | Unchanged | Statistical sense |

Landing page fixes from the brief.

| Before | After |
|---|---|
| Por que tricot, e o problema por trás do problema | Por que usar o tricot e como identificar o problema real (the session 05 title keeps the metaphor) |
| e com o que cada equipe sai | e os resultados esperados de cada equipe |
| A análise por trás dos dados tricot | Como analisar os dados do tricot (session 07 title and agenda too) |
| dos ranqueamentos dos agricultores | das preferências dos agricultores |
| O valor frente à testemunha, quão seguro é o ordenamento | O valor relativo à testemunha, a incerteza na ordem de preferência (session 23 description too) |
| Como raciocinamos com os dados? | Como interpretar os dados e tirar conclusões? |
| Opening paragraph | Cada equipe traz um estudo de caso sobre uma cultura agrícola. Os participantes verificam se o problema relatado corresponde ao problema real, avaliam se o tricot é adequado e saem com o planejamento do ensaio e um plano de gestão de dados. |

### Spanish

| Before | After |
|---|---|
| y con qué se va cada equipo | y qué resultados obtiene cada equipo |
| El análisis detrás de los datos tricot | Cómo analizar los datos de tricot (session 07 title and agenda too) |
| Qué, quiénes, dónde | Qué, para quién y dónde |
| ClimMob avanzado, diseño y operación | ClimMob avanzado, diseño y gestión de ensayos (session 16 title and agenda too) |
| Salas por cultivo | Grupos de trabajo por cultivo, with articles adjusted (los grupos, el mismo grupo) |

The Frame phase is Definir, in place of Enmarcar, on the landing page, in session 01, the agenda, the guide and the course page, where the students now define the problem, the users, the product and its market segment.

### French

| Before | After |
|---|---|
| Groupes par culture II : espace des solutions… | Groupes de travail par culture II. Espace des solutions… (as the deck title) |
| Situer les options sur quatre catégories | Répartir les options en quatre catégories |
| Normes, sobriété et gouvernance des données | Normes de données, juste assez de données et gouvernance (the session 17 deck title, which the landing page did not match) |
| Un dossier par analyse, R ou Python, et d'où viennent les données | Organisation des dossiers d'analyse, choix de R ou Python et sources de données (session 20 description too) |
| la solidité de l'ordre | l'incertitude du classement (session 23 description too) |
| Groupes d'utilisateurs et climat | Préférences selon les groupes d'utilisateurs et le climat (session 24 description too) |
| L'approche groupe de tâche | L'approche par groupes de tâches (session 11) |
| Salles par culture | Groupes de travail par culture |

### Kiswahili

Provisional, for the Swahili reviewers to confirm.

- **Plant breeding.** uzalishaji wa mbegu bora, which means producing good seed, became uboreshaji wa kijenetiki wa mazao in 22 places, and breeders became wataalamu wa uboreshaji wa mazao. Noun classes stay the same, so agreement holds.
- **Crop rooms.** Vyumba vya mazao became Vikundi vya kazi kwa zao, also ki-vi class.
- **Landing page.**

| Before | After |
|---|---|
| tatizo lililo nyuma ya tatizo (phase card) | chanzo halisi cha tatizo (the session 05 title keeps the metaphor) |
| mpango wa data | mpango wa usimamizi wa data |
| sayansi shirikishi | sayansi ya wananchi, as in the glossary |
| upangaji wa sehemu | upangaji wa baadhi ya machaguo |
| Thamani dhidi ya kigezo | Thamani ikilinganishwa na chaguo la marejeo (session 23 description too) |
| majaribio ya uwiano wa uwezekano | vipimo vya uwiano wa likelihood (likelihood ratio tests) |
| mpango kazi wa kesi yao | mpango wa utekelezaji wa utafiti wao |
| Bandika hiki kwenye msaidizi yeyote wa AI wenye mtandao | Bandika kiungo hiki kwenye msaidizi wowote wa AI mwenye ufikiaji wa intaneti |

### All languages

- The print instruction in Portuguese, Spanish and Swahili now reads press `S` for notes and `F` for full screen, then press `E` and use the browser's print option to save a PDF. French already said so.
- The guides in `guides/*.typ`, worksheet headers included, carry the new names in all five languages and were rebuilt with `quarto typst compile`.

## Open questions for reviewers

1. **Kiswahili, check.** kigezo still stands for check in about 85 places in the decks, most in sessions 11, 23, 22, 09 and 07, and vigezo in about 30. Some mean criterion or covariate, which is correct. Replacing the rest with chaguo la marejeo changes noun class (ki-vi to li-ma), so each sentence needs rewriting by a Swahili speaker.
2. **Kiswahili, ranking.** The brief suggests mpangilio wa chaguo kulingana na upendeleo. The glossary and decks use upangaji wa daraja. Changing it touches every analysis deck.
3. **Kiswahili, statistics.** Accepted local terms for likelihood, confidence interval and reliability.
4. **Spanish, ranking.** The glossary says clasificación, the landing page says ordenamientos. The brief warns that clasificación also means sorting into categories. Pick one term for es and apply it across the decks.
5. **Spanish, opening paragraph.** It comes from Almendra Cremaschi's review and adds prioritising and reformulating the problem, which the English does not say. Kept as she wrote it. Kauê to decide.
6. **Portuguese, two similar words.** Phase 4, Plan, is Planejar, while trial design is now planejamento do ensaio. Check the phase cards and session 01 read clearly.
7. **French, colons and spacing.** Titles use a full stop as in English. Non-breaking spaces before ? and : were not added.

## Checks

- `python3 script/translation-status.py`, all translations current against their English sources.
- Full site render with Quarto 1.11.9, no errors. The only warnings are the existing ones for Swahili translations of Quarto labels and the Abstract term.
- Overflow scan of every translated slide (Playwright, 1600 by 900), no text wider than its box. Title and group slides checked by eye in Portuguese and Swahili.
- Group guides rebuilt, pages checked by eye in English, Portuguese and Swahili.

## Second round, 12 December 2026

Changes from Kauê's read of the Portuguese site.

- pt. The noun is now "ranking", as used in Brazil, in place of "ranqueamento" (88 places, one figure label). The verbs "ranquear" and "ranqueiam" stay.
- pt. maniva is feminine ("a maniva", "da maniva", "à maniva"), 35 places. The es and fr texts already use maniva without an article.
- pt. "Oficina Analisar" is now "Oficina de análise de dados" in the agenda and the facilitator guide. "Faça-a" is rewritten.
- pt. Finger millet is "milheto" in session 05, session 10 and the group guide I.
- All languages. Citizen science now follows the Wikipedia definition, research with the participation of the general public as amateur or non-professional researchers, with the Wikipedia link in the session 03 references. The earlier caption read as a lack of training.
- All languages. The session 13 cost table names its case, potato in Rwanda.
- All languages. The session 04 slide "Market traits drive choice" is removed.
- sw. The new citizen science caption needs a check by a Swahili reviewer.

## Wikipedia term check, 12 December 2026

Glossary and deck terms compared with the French, Spanish, Portuguese and Swahili Wikipedias, about 40 terms across crops, statistics and design, agronomy and teaching.

- pt. Finger millet is "eleusine". In Brazil "milheto" names pearl millet, so it would mislead.
- es. Free riders are "polizones", the term Wikipedia uses for the free-rider problem.
- Glossary. "local variety" is the local check, the farmer's own variety. Landrace stays es "criolla", pt "crioula", as the decks already have it. Finger millet added as a row.
- Matching Wikipedia, no change. Crops (éleusine, mijo africano, ulezi, pois bambara, njugu mawe, kunde, caupí, feijão-caupi, pupunha, chontaduro, fonio). Design (plan en blocs incomplets équilibrés, delineamento em blocos casualizados, diseño de bloques incompletos, casualização, interacción genotipo-ambiente). Agronomy (culture associée, cultivo asociado, consórcio, mejoramiento genético, amélioration des plantes, banco de germoplasma, ugani). Teaching (acquis d'apprentissage, resultados de aprendizaje, resultados de aprendizagem, facilitateur, facilitador, ECTS).
- For reviewers. fr Wikipedia titles citizen science "sciences participatives" (French reviewers). sw Wikipedia writes fonio as "mfonio" (Swahili reviewers). Swahili statistics terms have no Wikipedia articles.

## Wikipedia follow-up, 12 December 2026

- Place names. es and pt write Ruanda in the session 04 cost table. sw writes Ecuador, while Swahili Wikipedia lists the country as Ekuador. Swahili reviewers to choose.
- Numbers. fr, es and pt tables, big numbers and formulas now use the decimal comma. Thousands use a non-breaking space in fr and a point in es and pt. Two figures (session 11 checks analysis, session 24 climate window) have decimal-comma ticks in those languages. sw keeps the English style.
- French typography. Spaces before ? ! : ; and guillemets already follow French usage. Spanish opening ¿ and ¡ already present.
- pt. "classificação" for a farmer's ranking became "ranking" in session 04, session 11 and the session 11 figures.
- New page, glossary.qmd in five languages, linked from the preparation page. Meanings are paraphrased, since Wikipedia is CC BY-SA, and each row links to the article in that language or to English.
- Photos. Commons candidates with checked licences are listed for Kauê. Nothing downloaded.

## Not reviewed in this round

- A line-by-line read of the 25 decks, their notes and figure labels in each language.
- The scientific checks of section 5 of the brief, deck by deck.
- ClimMob interface labels against the live interface.
- Mobile layout and printing to PDF.
