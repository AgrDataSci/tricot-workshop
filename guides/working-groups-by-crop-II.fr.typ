// Groupes de travail par culture II guide. Atelier de conception expérimentale, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-II.fr.typ guides/working-groups-by-crop-II.fr.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#set document(title: "Groupes de travail par culture II. Quelles options pourraient le résoudre, et que demander ?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.4cm, bottom: 1.6cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Atelier de conception expérimentale #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Fait partie de maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() sur #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "fr")
#set par(leading: 0.55em, justify: false)

#let step(time, title, body) = block(width: 100%, breakable: false, below: 1.25em)[
  #grid(
    columns: (2.1cm, 1fr),
    column-gutter: 0.45cm,
    box(fill: dkg, radius: 4pt, inset: (x: 6pt, y: 7pt), width: 100%)[
      #align(center)[#text(fill: white, weight: "bold", size: 10.5pt)[#time]]
    ],
    [
      #text(weight: "bold", size: 11pt, fill: dkg)[#title]
      #v(-0.35em)
      #body
    ],
  )
]

#let card(fill: ltg, body) = block(fill: fill, radius: 6pt, inset: 10pt, width: 100%, body)

#let ans(x) = if x != none { text(fill: bur, size: 9pt, style: "italic")[#x] }
#let field(label, height, body: none) = block(width: 100%, below: 0.55em, breakable: false)[
  #text(weight: "bold", size: 9pt, fill: dkg)[#label]
  #v(-0.25em)
  #rect(width: 100%, height: if body == none { height } else { auto }, stroke: 0.6pt + mdg, radius: 4pt, inset: 7pt)[#ans(body)]
]
#let head(x) = text(fill: white, weight: "bold", size: 8.5pt)[#x]

// Page 1. The guide

#text(size: 8.5pt, fill: mdg, weight: "bold")[ATELIER DE CONCEPTION EXPÉRIMENTALE · TRAVAIL EN GROUPE · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Groupes de travail par culture II]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Quelles options pourraient le résoudre, et que demander ?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Résultats attendus]
    - Des options classées selon quatre catégories
    - Une ébauche de profil de produit et une question de recherche
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Composition du groupe]
    - Le même groupe qu'à la première séance
    - Une personne anime et veille au temps. Les agriculteurs parlent en premier
    - Une personne remplit la page 2 en prenant des notes. La page 3 donne un exemple
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Apportez* la fiche de Groupes de travail par culture I, la fiche de présentation du cas, un tableau à feuilles, des feutres et des notes autocollantes.]

#v(1em)

#step("10 min", "Reformuler le problème")[
  Lisez à voix haute le problème validé dans Groupes de travail par culture I. Vérifiez que le groupe est toujours d'accord, en une phrase.
]

#step("20 min", "Lister et classer les options")[
  Listez les options pour chaque catégorie : *variétés*, *gestion*, *post-récolte*, *marchés*. Classez les trois meilleures selon l'effet attendu, le coût et le délai avant que les agriculteurs puissent les utiliser. Marquez celles que tricot peut tester, des options que les agriculteurs comparent côte à côte dans leur champ ou dans leur assiette.
]

#step("15 min", "Choisir des caractères que les agriculteurs peuvent juger")[
  Nommez le segment que vous servez et les caractères que les autres segments ne peuvent pas perdre. Choisissez jusqu'à dix caractères, indiquez s'ils sont essentiels ou souhaitables, et nommez la référence, la variété ou le produit que le marché utilise aujourd'hui.
  #v(0.1em)
  #card[#text(size: 8.5pt)[*Varient souvent avec le milieu* sécheresse, chaleur, maladies, cycle, rendement. Il faut beaucoup de fermes. *Souvent stables* couleur, taille des grains, goût, valeur marchande.]]
]

#step("15 min", "Écrire la question de recherche")[
  Complétez la phrase ci-dessous avec le segment, les caractères et les zones. Choisissez ensuite le type d'essai et le témoin, parmi les quatre types d'essais de la séance 11.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Une question de recherche par essai]
  #v(-0.2em)
  #align(center)[#text(size: 11.5pt, weight: "bold", fill: dkg)[Quelles options [les utilisateurs] préfèrent-ils pour [les caractères] dans [les zones] ?]]
  #v(-0.2em)
  #text(size: 8.5pt)[Les options vont dans le bloc « Pistes possibles » du canevas du cas, la question dans « Questions de recherche ». La planification part de là.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Pour aller plus loin.* Ragot et al. (2018) GBI Working Paper 2, hdl.handle.net/10568/91275. McGuire et al. (2024) Agricultural Systems, doi.org/10.1016/j.agsy.2024.103866. Chase et al. (2026) Product testing with users in agriculture and food, doi.org/10.5281/zenodo.20042955.
]

#pagebreak()

#let categories = ("Variétés", "Gestion", "Post-récolte", "Marchés")
#let sheet(kicker, title, ex: (:), note: none) = [
  #let sc = if ex.len() == 0 { 1.15 } else { 1 }
  #text(size: 8.5pt, fill: mdg, weight: "bold")[#kicker]
  #v(-0.2em)
  #text(size: 16pt, weight: "bold")[#title]
  #if note != none [
    #v(-0.3em)
    #text(size: 8.5pt, fill: gry)[#note]
  ]
  #v(0.1em)

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Culture et pays", 0.85cm * sc, body: ex.at("crop", default: none)),
    field("Personnes présentes (agriculteurs, techniciens)", 0.85cm * sc, body: ex.at("people", default: none)),
  )

  #field("1. Le problème validé, issu de Groupes de travail par culture I", 1.0cm * sc, body: ex.at("problem", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Options par catégorie. Classez les trois meilleures]
  #v(-0.2em)
  #table(
    columns: (2.5cm, 1fr, 1.4cm, 2.4cm),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Catégorie], head[Options], head[Rang], head[Testable avec tricot ?],
    ..range(4).map(i => {
      let r = ex.at("options", default: ((none, none, none), (none, none, none), (none, none, none), (none, none, none))).at(i)
      (text(weight: "bold", fill: dkg, size: 9pt)[#categories.at(i)], block(height: 0.7cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)))
    }).flatten(),
  )

  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("3. Le segment que nous servons", 1.0cm * sc, body: ex.at("serve", default: none)),
    field("Segments à surveiller, et les caractères qu'ils ne peuvent pas perdre", 1.0cm * sc, body: ex.at("monitor", default: none)),
  )

  #text(weight: "bold", size: 9pt, fill: dkg)[4\. Ébauche de profil de produit, dix caractères au plus]
  #v(-0.2em)
  #table(
    columns: (1fr, 2.6cm, 2.8cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Caractère], head[Essentiel ou souhaitable], head[Référence], head[Cible],
    ..range(6).map(i => {
      let r = ex.at("profile", default: range(6).map(_ => (none, none, none, none))).at(i)
      (block(height: 0.42cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)), ans(r.at(3)))
    }).flatten(),
  )

  #v(0.2em)
  #field("5. Question de recherche. Quelles options [les utilisateurs] préfèrent-ils pour [les caractères] dans [les zones] ?", 1.25cm * sc, body: ex.at("rq", default: none))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Type d'essai", 0.85cm * sc, body: ex.at("type", default: none)),
    field("Témoin", 0.85cm * sc, body: ex.at("check", default: none)),
  )
]

#sheet("GROUPES DE TRAVAIL PAR CULTURE II · FICHE DE TRAVAIL", "Nos options et notre question de recherche")

#pagebreak()

#sheet(
  "GROUPES DE TRAVAIL PAR CULTURE II · FICHE DE TRAVAIL · EXEMPLE",
  "Exemple : le fonio au Nigéria et au Bénin",
  note: [Suite de l'exemple du fonio de Groupes de travail par culture I. Ces réponses illustrent la façon de remplir la fiche. Ce ne sont pas des données.],
  ex: (
    crop: [Fonio, Nigéria et Bénin],
    people: [Producteurs de fonio, un sélectionneur, deux conseillers agricoles],
    problem: [La verse du fonio vient surtout de l'exposition des parcelles ouvertes aux vents forts, pas seulement des variétés.],
    options: (
      ([Accessions plus courtes, à tiges rigides, de la banque de gènes], [2], [Oui]),
      ([Haies et arbres brise-vent. Semis plus précoce], [1], [Semis oui, arbres trop longs]),
      ([Récolter avant pleine maturité, sécher sur bâche], [3], [Non]),
      ([Acheteurs qui paient plus pour un grain propre], [], [Non]),
    ),
    serve: [Femmes et hommes qui cultivent le fonio pour la vente en parcelles ouvertes],
    monitor: [Femmes qui décortiquent le fonio. Décorticage facile, grain blanc],
    profile: (
      ([Résistance à la verse], [Essentiel], [Variété locale], [Moins de verse]),
      ([Hauteur des plantes], [Essentiel], [Variété locale], [Plus courte]),
      ([Rendement en grain], [Essentiel], [Variété locale], [Au moins égal]),
      ([Facilité de décorticage], [Essentiel], [Variété locale], [Au moins égale]),
      ([Cycle], [Souhaitable], [Variété locale], [Égal ou plus court]),
      ([Couleur du grain], [Souhaitable], [Variété locale], [Blanc]),
    ),
    rq: [Quelles accessions de fonio les agricultrices et agriculteurs aux parcelles ouvertes préfèrent-ils pour la verse, le rendement et le décorticage dans les zones à fonio du Nigéria et du Bénin ?],
    type: [Pré-sélection, banque de gènes],
    check: [Trois variétés locales cultivées aujourd'hui],
  ),
)
