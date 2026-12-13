// Grupos de trabalho por cultura II guide. Oficina de Delineamento Experimental, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-II.pt.typ guides/working-groups-by-crop-II.pt.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#set document(title: "Grupos de trabalho por cultura II. Que opções poderiam resolvê-lo, e o que perguntamos?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.4cm, bottom: 1.6cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Oficina de Delineamento Experimental #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Parte da maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() de #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "pt")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[OFICINA DE DELINEAMENTO EXPERIMENTAL · TRABALHO EM GRUPO · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Grupos de trabalho por cultura II]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Que opções poderiam resolvê-lo, e o que perguntamos?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Resultados esperados]
    - Opções classificadas em quatro categorias
    - Um rascunho do perfil de produto e uma pergunta de pesquisa
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Quem participa]
    - O mesmo grupo da primeira sessão
    - Uma pessoa facilita e controla o tempo. Os agricultores falam primeiro
    - Uma pessoa faz as anotações na página 2. A página 3 traz um exemplo
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Tragam* a folha de Grupos de trabalho por cultura I, a ficha do caso, um cavalete com papel, canetas e notas adesivas.]

#v(1em)

#step("10 min", "Reformular o problema")[
  Leiam em voz alta o problema validado em Grupos de trabalho por cultura I. Confirmem que o grupo ainda concorda, em uma frase.
]

#step("20 min", "Mapear e classificar opções")[
  Listem opções para cada categoria: *variedades*, *manejo*, *pós-colheita*, *mercados*. Classifiquem as três melhores pelo efeito esperado, pelo custo e por quão cedo os agricultores poderiam usá-las. Marquem as que o tricot pode testar, opções que os agricultores comparam lado a lado na propriedade ou no prato.
]

#step("15 min", "Escolher características que os agricultores podem julgar")[
  Nomeiem o segmento que vocês atendem e as características que os outros segmentos não podem perder. Escolham até dez características, marquem cada uma como essencial ou desejável, e nomeiem a referência, a variedade ou o produto que o mercado usa hoje.
  #v(0.1em)
  #card[#text(size: 8.5pt)[*Costumam variar com o ambiente* seca, calor, doenças, ciclo, produtividade. Exigem muitas propriedades. *Costumam ser estáveis* cor, tamanho do grão, sabor, comerciabilidade.]]
]

#step("15 min", "Escrever a pergunta de pesquisa")[
  Completem a frase abaixo com o segmento, as características e as zonas. Depois escolham o tipo de ensaio e a testemunha, entre os quatro tipos de ensaio da sessão 11.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Uma pergunta de pesquisa por ensaio]
  #v(-0.2em)
  #align(center)[#text(size: 11.5pt, weight: "bold", fill: dkg)[Que opções [os usuários] preferem por [características] em [zonas]?]]
  #v(-0.2em)
  #text(size: 8.5pt)[As opções vão para o bloco «Caminhos candidatos» do painel do caso, a pergunta para «Perguntas de pesquisa». O planejamento parte daí.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Para saber mais.* Ragot et al. (2018) GBI Working Paper 2, hdl.handle.net/10568/91275. McGuire et al. (2024) Agricultural Systems, doi.org/10.1016/j.agsy.2024.103866. Chase et al. (2026) Product testing with users in agriculture and food, doi.org/10.5281/zenodo.20042955.
]

#pagebreak()

#let categories = ("Variedades", "Manejo", "Pós-colheita", "Mercados")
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
    field("Cultura e país", 0.85cm * sc, body: ex.at("crop", default: none)),
    field("Participantes (agricultores, equipe técnica)", 0.85cm * sc, body: ex.at("people", default: none)),
  )

  #field("1. O problema validado, de Grupos de trabalho por cultura I", 1.0cm * sc, body: ex.at("problem", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Opções por categoria. Classifiquem as três melhores]
  #v(-0.2em)
  #table(
    columns: (2.5cm, 1fr, 1.4cm, 2.4cm),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Categoria], head[Opções], head[Posição], head[Testável com tricot?],
    ..range(4).map(i => {
      let r = ex.at("options", default: ((none, none, none), (none, none, none), (none, none, none), (none, none, none))).at(i)
      (text(weight: "bold", fill: dkg, size: 9pt)[#categories.at(i)], block(height: 0.7cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)))
    }).flatten(),
  )

  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("3. O segmento que atendemos", 1.0cm * sc, body: ex.at("serve", default: none)),
    field("Segmentos a acompanhar, e as características que não podem perder", 1.0cm * sc, body: ex.at("monitor", default: none)),
  )

  #text(weight: "bold", size: 9pt, fill: dkg)[4\. Rascunho do perfil de produto, até dez características]
  #v(-0.2em)
  #table(
    columns: (1fr, 2.6cm, 2.8cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Característica], head[Essencial ou desejável], head[Referência], head[Meta],
    ..range(6).map(i => {
      let r = ex.at("profile", default: range(6).map(_ => (none, none, none, none))).at(i)
      (block(height: 0.42cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)), ans(r.at(3)))
    }).flatten(),
  )

  #v(0.2em)
  #field("5. Pergunta de pesquisa. Que opções [os usuários] preferem por [características] em [zonas]?", 1.25cm * sc, body: ex.at("rq", default: none))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Tipo de ensaio", 0.85cm * sc, body: ex.at("type", default: none)),
    field("Testemunha", 0.85cm * sc, body: ex.at("check", default: none)),
  )
]

#sheet("GRUPOS DE TRABALHO POR CULTURA II · FOLHA DE TRABALHO", "Nossas opções e pergunta de pesquisa")

#pagebreak()

#sheet(
  "GRUPOS DE TRABALHO POR CULTURA II · FOLHA DE TRABALHO · EXEMPLO",
  "Exemplo: fônio na Nigéria e no Benim",
  note: [Continua o exemplo do fônio de Grupos de trabalho por cultura I. As respostas mostram como preencher a folha. Não são dados.],
  ex: (
    crop: [Fônio, Nigéria e Benim],
    people: [Produtores de fônio, um melhorista e dois extensionistas],
    problem: [O acamamento do fônio vem sobretudo da exposição das áreas abertas a ventos fortes, não só das variedades.],
    options: (
      ([Acessos mais baixos, de colmo rígido, do banco de germoplasma], [2], [Sim]),
      ([Árvores e cercas quebra-vento. Semeadura mais cedo], [1], [Semeadura sim, árvores levam anos]),
      ([Colher antes da maturação plena, secar sobre lona], [3], [Não]),
      ([Compradores que pagam mais por grão limpo], [], [Não]),
    ),
    serve: [Mulheres e homens que plantam fônio para venda em áreas abertas],
    monitor: [Mulheres que descascam o fônio. Descasque fácil, grão branco],
    profile: (
      ([Resistência ao acamamento], [Essencial], [Variedade local], [Menos acamamento]),
      ([Altura da planta], [Essencial], [Variedade local], [Mais baixa]),
      ([Produtividade de grão], [Essencial], [Variedade local], [No mínimo igual]),
      ([Facilidade de descasque], [Essencial], [Variedade local], [No mínimo igual]),
      ([Ciclo], [Desejável], [Variedade local], [Igual ou mais curto]),
      ([Cor do grão], [Desejável], [Variedade local], [Branco]),
    ),
    rq: [Que acessos de fônio as agricultoras e os agricultores com áreas abertas preferem por acamamento, produtividade e descasque nas zonas de fônio da Nigéria e do Benim?],
    type: [Pré-melhoramento, banco de germoplasma],
    check: [Três variedades locais plantadas hoje],
  ),
)
