// Grupos de trabajo por cultivo II guide. Taller de Diseño Experimental, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-II.es.typ guides/working-groups-by-crop-II.es.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#set document(title: "Grupos de trabajo por cultivo II. ¿Qué opciones podrían resolverlo y qué preguntamos?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.4cm, bottom: 1.6cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Taller de Diseño Experimental #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Parte de maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() de #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "es")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[TALLER DE DISEÑO EXPERIMENTAL · TRABAJO EN GRUPO · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Grupos de trabajo por cultivo II]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[¿Qué opciones podrían resolverlo y qué preguntamos?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Resultados esperados]
    - Opciones clasificadas según cuatro categorías
    - Un borrador del perfil de producto y una pregunta de investigación
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Quiénes participan]
    - El mismo grupo de la primera sesión
    - Una persona facilita y controla el tiempo. Los agricultores hablan primero
    - Una persona toma notas y llena la página 2. La página 3 muestra un ejemplo
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Traigan* la hoja de Grupos de trabajo por cultivo I, la ficha del caso, un rotafolio, marcadores y notas adhesivas.]

#v(1em)

#step("10 min", "Reformular el problema")[
  Lean en voz alta el problema validado en Grupos de trabajo por cultivo I. Comprueben que el grupo sigue de acuerdo, en una frase.
]

#step("20 min", "Mapear y clasificar opciones")[
  Listen opciones para cada categoría: *variedades*, *manejo*, *poscosecha*, *mercados*. Clasifiquen las tres mejores por efecto esperado, costo y cuán pronto los agricultores podrían usarlas. Marquen las que tricot puede probar, opciones que los agricultores comparan lado a lado en su finca o en su plato.
]

#step("15 min", "Elegir características que los agricultores pueden juzgar")[
  Nombren el segmento al que sirven y las características que los demás segmentos no pueden perder. Elijan hasta diez características, marquen cada una como esencial o deseable, y nombren la referencia, la variedad o el producto que el mercado usa hoy.
  #v(0.1em)
  #card[#text(size: 8.5pt)[*Suelen cambiar con el ambiente* sequía, calor, enfermedades, ciclo, rendimiento. Requieren muchas fincas. *Suelen ser estables* color, tamaño del grano, sabor, comerciabilidad.]]
]

#step("15 min", "Escribir la pregunta de investigación")[
  Completen la frase de abajo con el segmento, las características y las zonas. Luego elijan el tipo de ensayo y el testigo, entre los cuatro tipos de ensayo de la sesión 11.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Una pregunta de investigación por ensayo]
  #v(-0.2em)
  #align(center)[#text(size: 11.5pt, weight: "bold", fill: dkg)[¿Qué opciones prefieren [los usuarios] por [las características] en [las zonas]?]]
  #v(-0.2em)
  #text(size: 8.5pt)[Las opciones van al bloque «Vías candidatas» del lienzo del caso, la pregunta a «Preguntas de investigación». La planificación parte de ahí.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Para saber más.* Ragot et al. (2018) GBI Working Paper 2, hdl.handle.net/10568/91275. McGuire et al. (2024) Agricultural Systems, doi.org/10.1016/j.agsy.2024.103866. Chase et al. (2026) Product testing with users in agriculture and food, doi.org/10.5281/zenodo.20042955.
]

#pagebreak()

#let categories = ("Variedades", "Manejo", "Poscosecha", "Mercados")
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
    field("Cultivo y país", 0.85cm * sc, body: ex.at("crop", default: none)),
    field("Participantes (agricultores, personal técnico)", 0.85cm * sc, body: ex.at("people", default: none)),
  )

  #field("1. El problema validado, de Grupos de trabajo por cultivo I", 1.0cm * sc, body: ex.at("problem", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Opciones por categoría. Clasifiquen las tres mejores]
  #v(-0.2em)
  #table(
    columns: (2.5cm, 1fr, 1.4cm, 2.4cm),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Categoría], head[Opciones], head[Rango], head[¿Se prueba con tricot?],
    ..range(4).map(i => {
      let r = ex.at("options", default: ((none, none, none), (none, none, none), (none, none, none), (none, none, none))).at(i)
      (text(weight: "bold", fill: dkg, size: 9pt)[#categories.at(i)], block(height: 0.7cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)))
    }).flatten(),
  )

  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("3. El segmento al que servimos", 1.0cm * sc, body: ex.at("serve", default: none)),
    field("Segmentos a vigilar, y las características que no pueden perder", 1.0cm * sc, body: ex.at("monitor", default: none)),
  )

  #text(weight: "bold", size: 9pt, fill: dkg)[4\. Borrador del perfil de producto, hasta diez características]
  #v(-0.2em)
  #table(
    columns: (1fr, 2.6cm, 2.8cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Característica], head[Esencial o deseable], head[Referencia], head[Meta],
    ..range(6).map(i => {
      let r = ex.at("profile", default: range(6).map(_ => (none, none, none, none))).at(i)
      (block(height: 0.42cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)), ans(r.at(3)))
    }).flatten(),
  )

  #v(0.2em)
  #field("5. Pregunta de investigación. ¿Qué opciones prefieren [los usuarios] por [las características] en [las zonas]?", 1.25cm * sc, body: ex.at("rq", default: none))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Tipo de ensayo", 0.85cm * sc, body: ex.at("type", default: none)),
    field("Testigo", 0.85cm * sc, body: ex.at("check", default: none)),
  )
]

#sheet("GRUPOS DE TRABAJO POR CULTIVO II · HOJA DE TRABAJO", "Nuestras opciones y pregunta de investigación")

#pagebreak()

#sheet(
  "GRUPOS DE TRABAJO POR CULTIVO II · HOJA DE TRABAJO · EJEMPLO",
  "Ejemplo: fonio en Nigeria y Benín",
  note: [Continúa el ejemplo del fonio de Grupos de trabajo por cultivo I. Las respuestas ilustran cómo llenar la hoja. No son datos.],
  ex: (
    crop: [Fonio, Nigeria y Benín],
    people: [Productores de fonio, un fitomejorador y dos extensionistas],
    problem: [El acame del fonio se debe sobre todo a la exposición de las parcelas abiertas al viento fuerte, no solo a las variedades.],
    options: (
      ([Accesiones más bajas, de tallo rígido, del banco de germoplasma], [2], [Sí]),
      ([Árboles y setos rompevientos. Siembra más temprana], [1], [Siembra sí, árboles tardan años]),
      ([Cosechar antes de la madurez plena, secar sobre lonas], [3], [No]),
      ([Compradores que pagan más por grano limpio], [], [No]),
    ),
    serve: [Mujeres y hombres que cultivan fonio para la venta en parcelas abiertas],
    monitor: [Mujeres que descascaran fonio. Descascarado fácil, grano blanco],
    profile: (
      ([Resistencia al acame], [Esencial], [Variedad local], [Menos acame]),
      ([Altura de planta], [Esencial], [Variedad local], [Más baja]),
      ([Rendimiento de grano], [Esencial], [Variedad local], [Al menos igual]),
      ([Facilidad de descascarado], [Esencial], [Variedad local], [Al menos igual]),
      ([Ciclo], [Deseable], [Variedad local], [Igual o más corto]),
      ([Color del grano], [Deseable], [Variedad local], [Blanco]),
    ),
    rq: [¿Qué accesiones de fonio prefieren las agricultoras y los agricultores con parcelas abiertas por acame, rendimiento y descascarado en las zonas de fonio de Nigeria y Benín?],
    type: [Premejoramiento, banco de germoplasma],
    check: [Tres variedades locales que se cultivan hoy],
  ),
)
