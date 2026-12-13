// Grupos de trabajo por cultivo I guide. Taller de Diseño Experimental, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-I.es.typ guides/working-groups-by-crop-I.es.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Grupos de trabajo por cultivo I. ¿El problema señalado es el problema real?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Taller de Diseño Experimental #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Parte de maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() de #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "es")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[TALLER DE DISEÑO EXPERIMENTAL · TRABAJO EN GRUPO · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Grupos de trabajo por cultivo I]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[¿El problema señalado es el problema real?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Resultados esperados]
    - El problema en una frase, validado con los agricultores
    - La evidencia que se debe reunir antes de diseñar un ensayo
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Quiénes participan]
    - Agricultores y personal técnico del mismo cultivo y país
    - Una persona facilita y controla el tiempo. Los agricultores hablan primero
    - Una persona toma notas y llena la página 2. La página 3 muestra un ejemplo
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Traigan* la ficha de una página del caso, un rotafolio, marcadores y notas adhesivas.]

#v(1em)

#step("10 min", "Formular el problema señalado")[
  Lean el problema de la ficha con las palabras de los agricultores y escríbanlo en la parte superior del rotafolio. Dejen la discusión de soluciones para después.
]

#step("20 min", "Los agricultores explican cuándo, dónde y cómo")[
  Primero responden los agricultores y después el personal técnico.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3cm,
    row-gutter: 0.15cm,
    [- ¿A quién afecta el problema?],
    [- ¿Cuándo y dónde ocurre?],
    [- ¿Cuánto se pierde?],
    [- ¿Qué han probado los agricultores?],
  )
]

#step("20 min", "Encontrar tres explicaciones alternativas")[
  Dibujen el árbol del problema. Pongan el problema en el tronco, sus efectos arriba y las posibles causas abajo. Usen una raíz por categoría: *genética*, *manejo*, *poscosecha* y *mercados*. Pregunten cinco veces «¿por qué?» a partir de la causa más plausible. El mejoramiento genético es una de las cuatro categorías.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Ejemplo, mijo dedo en Uganda.* Los agricultores dicen que se caen los granos y piden espigas compactas. Se observó que secan las espigas sobre el suelo desnudo. Una lona de secado puede resolver el problema.]
  ]
]

#step("10 min", "Acordar qué evidencia distingue las explicaciones")[
  Para cada explicación, pregunten qué observarían si fuera cierta y cómo comprobarlo: visita de campo, encuesta breve, datos existentes o una prueba pequeña. Combinen métodos. Los grupos focales, las encuestas y los datos de campo pueden revelar limitaciones distintas en los mismos lugares.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Expresar el resultado con un verbo de acción concreto]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    [*Usen* describir, evaluar, identificar, comparar],
    [*Eviten* comprender, explorar, mejorar],
  )
  #v(-0.2em)
  #text(size: 8.5pt)[Anoten el problema en el recuadro «Problema explorado y validado» del lienzo del caso. Los Grupos de trabajo por cultivo II parten de ese problema.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Para saber más.* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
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
    field("Cultivo y país", 0.9cm, body: ex.at("crop", default: none)),
    field("Participantes (agricultores, personal técnico)", 0.9cm, body: ex.at("people", default: none)),
  )

  #field("1. El problema señalado, en palabras de los agricultores", 1.5cm, body: ex.at("reported", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Cuándo, dónde y cómo]
  #v(-0.1em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    row-gutter: 0.15cm,
    field("¿A quién afecta el problema?", 1.7cm, body: ex.at("whose", default: none)),
    field("¿Cuándo y dónde ocurre?", 1.7cm, body: ex.at("when", default: none)),
    field("¿Cuánto se pierde?", 1.7cm, body: ex.at("loss", default: none)),
    field("¿Qué han probado los agricultores?", 1.7cm, body: ex.at("tried", default: none)),
  )

  #v(0.3em)
  #text(weight: "bold", size: 9pt, fill: dkg)[3\. Pregunten cinco veces por qué, a partir del problema señalado]
  #v(-0.2em)
  #table(
    columns: (2cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 7pt,
    ..range(5).map(i => (
      text(fill: dkg, weight: "bold")[¿Por qué?],
      block(height: 0.95cm, if ex.at("whys", default: none) != none { text(fill: bur, size: 9.5pt, style: "italic")[#ex.whys.at(i)] }),
    )).flatten(),
  )

  #v(0.3em)
  #field("4. El problema validado en una frase y la evidencia por reunir. Pásenlos al lienzo del caso", 2.2cm, body: ex.at("validated", default: none))
]

#sheet("GRUPOS DE TRABAJO POR CULTIVO I · HOJA DE TRABAJO", "Nuestro problema, validado con los agricultores")

#pagebreak()

#sheet(
  "GRUPOS DE TRABAJO POR CULTIVO I · HOJA DE TRABAJO · EJEMPLO",
  "Ejemplo: fonio en Nigeria y Benín",
  note: [Basado en el caso del fonio de la sesión 05. Las respuestas ilustran cómo llenar la hoja.],
  ex: (
    crop: [Fonio, Nigeria y Benín],
    people: [Productores de fonio, un fitomejorador y dos extensionistas],
    reported: [«Nuestro fonio se cae antes de la cosecha. Necesitamos variedades resistentes al acame».],
    whose: [Agricultores con parcelas abiertas, sin árboles ni setos alrededor],
    when: [Al final de la temporada, con las panojas pesadas y en días de viento fuerte],
    loss: [Aún no se mide. Las plantas acamadas son difíciles de cosechar y se pierde grano],
    tried: [Cosechar antes y atar las plantas entre sí en pequeñas partes de la parcela],
    whys: (
      [¿Por qué pierden fonio? Las plantas se acaman antes de la cosecha.],
      [¿Por qué se acaman? El viento fuerte golpea las plantas cuando las panojas pesan.],
      [¿Por qué golpea tan fuerte? No hay nada que frene el viento alrededor de las parcelas.],
      [¿Por qué están abiertas las parcelas? Se quitaron los árboles y setos para cultivar.],
      [¿Por qué no se repusieron? No se probaron cortinas rompevientos con los agricultores.],
    ),
    validated: [El acame depende de las variedades y sobre todo de la exposición al viento fuerte. Comparen parcelas con y sin árboles cercanos. Pregunten qué especies plantarían los agricultores como cortinas rompevientos.],
  ),
)
