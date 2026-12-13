// Groupes de travail par culture I guide. Atelier de conception expérimentale, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-I.fr.typ guides/working-groups-by-crop-I.fr.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Groupes de travail par culture I. Le problème signalé est-il le vrai problème ?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Atelier de conception expérimentale #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Fait partie de maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() sur #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "fr")
#set par(leading: 0.55em, justify: false)

#let step(time, title, body) = block(width: 100%, breakable: false, below: 1.35em)[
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

#let bur = rgb("#6b4044")
#let field(label, height, body: none) = block(width: 100%, below: 0.8em, breakable: false)[
  #text(weight: "bold", size: 9pt, fill: dkg)[#label]
  #v(-0.25em)
  #rect(width: 100%, height: height, stroke: 0.6pt + mdg, radius: 4pt, inset: 7pt)[
    #if body != none { text(fill: bur, size: 9.5pt, style: "italic")[#body] }
  ]
]

// Page 1. The guide

#text(size: 8.5pt, fill: mdg, weight: "bold")[ATELIER DE CONCEPTION EXPÉRIMENTALE · TRAVAIL EN GROUPE · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Groupes de travail par culture I]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Le problème signalé est-il le vrai problème ?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Résultats attendus]
    - Le problème formulé en une phrase et validé avec les agriculteurs
    - Les éléments à recueillir avant de concevoir un essai
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Composition du groupe]
    - Agriculteurs et techniciens travaillant sur la même culture dans le même pays
    - Une personne anime et veille au temps. Les agriculteurs parlent en premier
    - Une personne remplit la page 2 en prenant des notes. La page 3 donne un exemple
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Apportez* la fiche de présentation du cas, un tableau à feuilles, des feutres et des notes autocollantes.]

#v(1em)

#step("10 min", "Formuler le problème signalé")[
  Lisez le problème décrit dans la fiche, avec les mots des agriculteurs. Écrivez-le en haut du tableau. Gardez la discussion sur les solutions pour plus tard.
]

#step("20 min", "Les agriculteurs expliquent quand, où et comment")[
  Les agriculteurs répondent en premier, puis les techniciens.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3cm,
    row-gutter: 0.15cm,
    [- Qui rencontre ce problème ?],
    [- Quand et où se produit-il ?],
    [- Quelles sont les pertes ?],
    [- Qu’ont déjà essayé les agriculteurs ?],
  )
]

#step("20 min", "Trouver trois autres explications")[
  Dessinez l’arbre du problème. Placez le problème sur le tronc, ses effets au-dessus et les causes possibles en dessous, avec une racine par catégorie : *génétique*, *pratiques culturales*, *après-récolte*, *marchés*. Demandez cinq fois « pourquoi ? » en partant de la cause la plus plausible. La sélection variétale est une catégorie parmi quatre.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Exemple, éleusine en Ouganda.* Les agriculteurs signalent des pertes de grains et demandent des épis aux doigts serrés. Ils font sécher les épis à même le sol. Une bâche de séchage peut répondre au problème.]
  ]
]

#step("10 min", "Définir les éléments qui départageront les explications")[
  Pour chaque explication, demandez ce que vous observeriez si elle était vraie et comment le vérifier : visite de terrain, courte enquête, données existantes ou petit essai. Combinez plusieurs méthodes. Les groupes de discussion, les enquêtes et les observations de terrain peuvent révéler des contraintes différentes aux mêmes endroits.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Formuler le résultat avec un verbe d’action précis]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    [*À privilégier* décrire, évaluer, identifier, comparer],
    [*À éviter* comprendre, explorer, améliorer],
  )
  #v(-0.2em)
  #text(size: 8.5pt)[Reportez le problème dans la rubrique « Problème exploré et validé » du canevas du cas. Il servira de point de départ aux Groupes de travail par culture II.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Pour aller plus loin.* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
]

#pagebreak()

// Page 2 is the blank worksheet, page 3 the same sheet filled in with the fonio story.

#let sheet(kicker, title, ex: (:), note: none) = [
  #text(size: 8.5pt, fill: mdg, weight: "bold")[#kicker]
  #v(-0.2em)
  #text(size: 16pt, weight: "bold")[#title]
  #if note != none [
    #v(-0.3em)
    #text(size: 8.5pt, fill: gry)[#note]
  ]
  #v(0.2em)

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Culture et pays", 0.9cm, body: ex.at("crop", default: none)),
    field("Personnes présentes (agriculteurs, techniciens)", 0.9cm, body: ex.at("people", default: none)),
  )

  #field("1. Le problème signalé, dans les mots des agriculteurs", 1.5cm, body: ex.at("reported", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Quand, où et comment]
  #v(-0.1em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    row-gutter: 0.15cm,
    field("Qui rencontre ce problème ?", 1.7cm, body: ex.at("whose", default: none)),
    field("Quand et où se produit-il ?", 1.7cm, body: ex.at("when", default: none)),
    field("Quelles sont les pertes ?", 1.7cm, body: ex.at("loss", default: none)),
    field("Qu’ont déjà essayé les agriculteurs ?", 1.7cm, body: ex.at("tried", default: none)),
  )

  #v(0.3em)
  #text(weight: "bold", size: 9pt, fill: dkg)[3\. Demandez cinq fois pourquoi, en partant du problème signalé]
  #v(-0.2em)
  #table(
    columns: (2cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 7pt,
    ..range(5).map(i => (
      text(fill: dkg, weight: "bold")[Pourquoi ?],
      block(height: 0.95cm, if ex.at("whys", default: none) != none { text(fill: bur, size: 9.5pt, style: "italic")[#ex.whys.at(i)] }),
    )).flatten(),
  )

  #v(0.3em)
  #field("4. Le problème validé en une phrase et les éléments à recueillir. Reportez-les dans le canevas du cas", 2.2cm, body: ex.at("validated", default: none))
]

#sheet("GROUPES DE TRAVAIL PAR CULTURE I · FICHE DE TRAVAIL", "Notre problème, validé avec les agriculteurs")

#pagebreak()

#sheet(
  "GROUPES DE TRAVAIL PAR CULTURE I · FICHE DE TRAVAIL · EXEMPLE",
  "Exemple : le fonio au Nigéria et au Bénin",
  note: [D’après le cas du fonio de la séance 05. Ces réponses illustrent la façon de remplir la fiche.],
  ex: (
    crop: [Fonio, Nigéria et Bénin],
    people: [Producteurs de fonio, un sélectionneur, deux conseillers agricoles],
    reported: [« Notre fonio se couche avant la récolte. Il nous faut des variétés qui résistent à la verse. »],
    whose: [Les agriculteurs dont les parcelles sont dégagées, sans arbres ni haies],
    when: [En fin de saison, les jours de grand vent, quand les panicules sont lourdes],
    loss: [Pertes à mesurer. Les plants versés sont difficiles à récolter et des grains tombent au sol],
    tried: [Récolter plus tôt et attacher les plants ensemble sur de petites surfaces],
    whys: (
      [Pourquoi perd-on du fonio ? Les plants versent avant la récolte.],
      [Pourquoi versent-ils ? Des vents forts frappent les plants quand les panicules sont lourdes.],
      [Pourquoi le vent est-il si fort ? Rien ne freine le vent autour des parcelles.],
      [Pourquoi les parcelles sont-elles dégagées ? On a enlevé les arbres et les haies pour cultiver.],
      [Pourquoi ne les a-t-on pas remplacés ? Les brise-vent n’ont pas été testés avec les agriculteurs.],
    ),
    validated: [La verse du fonio dépend des variétés et surtout de l’exposition des parcelles aux vents forts. Comparez la verse dans des parcelles avec et sans arbres à proximité. Demandez quelles espèces les agriculteurs planteraient comme brise-vent.],
  ),
)
