// Grupos de trabalho por cultura I guide. Oficina de Delineamento Experimental, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-I.pt.typ guides/working-groups-by-crop-I.pt.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Grupos de trabalho por cultura I. O problema relatado é o problema real?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Oficina de Delineamento Experimental #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Parte da maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() de #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "pt")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[OFICINA DE DELINEAMENTO EXPERIMENTAL · TRABALHO EM GRUPO · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Grupos de trabalho por cultura I]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[O problema relatado é o problema real?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Resultados esperados]
    - O problema em uma frase, validado com os agricultores
    - As evidências a reunir antes de planejar um ensaio
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Quem participa]
    - Agricultores e equipe técnica da mesma cultura e do mesmo país
    - Uma pessoa facilita e controla o tempo. Os agricultores falam primeiro
    - Uma pessoa faz as anotações na página 2. A página 3 traz um exemplo
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Tragam* a ficha de uma página do caso, um cavalete com papel, canetas e notas adesivas.]

#v(1em)

#step("10 min", "Formular o problema relatado")[
  Leiam o problema da ficha com as palavras dos agricultores. Escrevam-no no alto da folha. Deixem a discussão sobre soluções para depois.
]

#step("20 min", "Os agricultores explicam quando, onde e como")[
  Os agricultores respondem primeiro. Depois responde a equipe técnica.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3cm,
    row-gutter: 0.15cm,
    [- Quem enfrenta o problema?],
    [- Quando e onde acontece?],
    [- Quanto se perde?],
    [- O que os agricultores já tentaram?],
  )
]

#step("20 min", "Encontrar três explicações alternativas")[
  Desenhem a árvore do problema. Coloquem o problema no tronco, os efeitos acima e as possíveis causas abaixo. Usem uma raiz por categoria: *genética*, *manejo*, *pós-colheita* e *mercados*. Perguntem cinco vezes «por quê?» a partir da causa mais provável. O melhoramento genético é uma das quatro categorias.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Exemplo, eleusine em Uganda.* Os agricultores relatam perdas de grãos e pedem espigas mais compactas. As espigas secam sobre o solo descoberto. Uma lona para a secagem pode resolver o problema.]
  ]
]

#step("10 min", "Definir as evidências que distinguem as explicações")[
  Para cada explicação, perguntem o que observariam se fosse verdadeira e como verificar: visita de campo, levantamento curto, dados existentes ou um pequeno teste. Combinem métodos. Grupos focais, levantamentos e dados de campo podem revelar limitações diferentes nos mesmos locais.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Formular o resultado com um verbo de ação concreto]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    [*Usem* descrever, avaliar, identificar, comparar],
    [*Evitem* compreender, explorar, melhorar],
  )
  #v(-0.2em)
  #text(size: 8.5pt)[Registrem o problema no quadro «Problema explorado e validado» do painel do caso. Ele será o ponto de partida dos Grupos de trabalho por cultura II.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Para saber mais.* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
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
    field("Cultura e país", 0.9cm, body: ex.at("crop", default: none)),
    field("Participantes (agricultores, equipe técnica)", 0.9cm, body: ex.at("people", default: none)),
  )

  #field("1. O problema relatado, nas palavras dos agricultores", 1.5cm, body: ex.at("reported", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Quando, onde e como]
  #v(-0.1em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    row-gutter: 0.15cm,
    field("Quem enfrenta o problema?", 1.7cm, body: ex.at("whose", default: none)),
    field("Quando e onde acontece?", 1.7cm, body: ex.at("when", default: none)),
    field("Quanto se perde?", 1.7cm, body: ex.at("loss", default: none)),
    field("O que os agricultores já tentaram?", 1.7cm, body: ex.at("tried", default: none)),
  )

  #v(0.3em)
  #text(weight: "bold", size: 9pt, fill: dkg)[3\. Perguntem cinco vezes por quê, a partir do problema relatado]
  #v(-0.2em)
  #table(
    columns: (2cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 7pt,
    ..range(5).map(i => (
      text(fill: dkg, weight: "bold")[Por quê?],
      block(height: 0.95cm, if ex.at("whys", default: none) != none { text(fill: bur, size: 9.5pt, style: "italic")[#ex.whys.at(i)] }),
    )).flatten(),
  )

  #v(0.3em)
  #field("4. O problema validado em uma frase e as evidências a reunir. Registrem no painel do caso", 2.2cm, body: ex.at("validated", default: none))
]

#sheet("GRUPOS DE TRABALHO POR CULTURA I · FOLHA DE TRABALHO", "Nosso problema, validado com os agricultores")

#pagebreak()

#sheet(
  "GRUPOS DE TRABALHO POR CULTURA I · FOLHA DE TRABALHO · EXEMPLO",
  "Exemplo: fônio na Nigéria e no Benim",
  note: [Com base no caso do fônio da sessão 05. As respostas mostram como preencher a folha.],
  ex: (
    crop: [Fônio, Nigéria e Benim],
    people: [Produtores de fônio, um melhorista e dois extensionistas],
    reported: [«Nosso fônio tomba antes da colheita. Precisamos de variedades resistentes ao acamamento.»],
    whose: [Agricultores com áreas de cultivo abertas, sem árvores nem cercas vivas ao redor],
    when: [No fim da safra, em dias de vento forte, quando as panículas estão pesadas],
    loss: [Ainda sem medição. Plantas acamadas dificultam a colheita e parte dos grãos cai no chão],
    tried: [Colher mais cedo e amarrar as plantas em pequenos trechos da área de cultivo],
    whys: (
      [Por que os agricultores perdem fônio? As plantas acamam antes da colheita.],
      [Por que acamam? Ventos fortes atingem as plantas quando as panículas estão pesadas.],
      [Por que o vento é tão forte? Nada reduz a força do vento ao redor da lavoura.],
      [Por que as áreas são abertas? Árvores e cercas vivas foram retiradas para plantar.],
      [Por que não foram repostas? Ninguém testou quebra-ventos com os agricultores.],
    ),
    validated: [O acamamento depende das variedades e, principalmente, da exposição a ventos fortes. Comparem áreas com e sem árvores próximas. Perguntem quais espécies os agricultores plantariam como quebra-ventos.],
  ),
)
