// Crop rooms I guide. Experimental Design Workshop, part of maniva.
// Build: quarto typst compile guides/crop-rooms-I.typ guides/crop-rooms-I.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Crop rooms I. Is the reported problem the real problem?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Experimental Design Workshop #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Part of maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display("1 of 1", both: true)
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "en")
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

#let field(label, height) = block(width: 100%, below: 0.8em, breakable: false)[
  #text(weight: "bold", size: 9pt, fill: dkg)[#label]
  #v(-0.25em)
  #rect(width: 100%, height: height, stroke: 0.6pt + mdg, radius: 4pt)
]

// Page 1. The guide

#text(size: 8.5pt, fill: mdg, weight: "bold")[EXPERIMENTAL DESIGN WORKSHOP · GROUP SESSION · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Crop rooms I]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Is the reported problem the real problem?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[You leave with]
    - The problem in one sentence, checked with farmers
    - The evidence to collect before you design a trial
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Who is in the room]
    - Farmers and technical staff of one crop and country
    - A facilitator who keeps time. Farmers speak first
    - A note taker who fills page 2
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Bring* the one-page case brief, a flip chart, markers and sticky notes.]

#v(1em)

#step("10 min", "State the reported problem")[
  Read the problem from the case brief, in the farmers' own words, and write it at the top of the flip chart. Do not discuss solutions yet.
]

#step("20 min", "Farmers explain when, where and how")[
  Farmers answer first, technical staff second.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3cm,
    row-gutter: 0.15cm,
    [- Whose problem is it?],
    [- When and where does it happen?],
    [- How much is lost?],
    [- What have farmers tried?],
  )
]

#step("20 min", "Find three alternative explanations")[
  Draw the problem tree. Put the reported problem on the trunk, its effects above and possible causes below, one root per lever: *genetics*, *management*, *post-harvest*, *markets*. Then ask "why?" five times for the strongest cause. Breeding is one lever among four.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Example, finger millet in Uganda.* Reported: grain falls, farmers ask for compact fingers. Found: heads are dried on bare soil. Lever: a tarp for drying, not a breeding pipeline.]
  ]
]

#step("10 min", "Agree what evidence tells them apart")[
  For each explanation, ask what you would see if it were true, and how to check it: a field visit, a short survey, existing data or a small test. Use more than one method. Focus groups, surveys and field data can name different constraints in the same places.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Write the result with a verb you can finish]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    [*Use* describe, evaluate, identify, compare],
    [*Avoid* understand, explore, improve],
  )
  #v(-0.2em)
  #text(size: 8.5pt)[The validated problem goes to the block "Explored and validated problem" of the case canvas. Crop rooms II starts from it.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Read more.* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
]

#pagebreak()

// Page 2. The worksheet

#text(size: 8.5pt, fill: mdg, weight: "bold")[CROP ROOMS I · WORKSHEET]
#v(-0.2em)
#text(size: 16pt, weight: "bold")[Our problem, checked with farmers]
#v(0.2em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  field("Crop and country", 0.9cm),
  field("People in the room (farmers, staff)", 0.9cm),
)

#field("1. The reported problem, in the farmers' words", 1.4cm)

#text(weight: "bold", size: 9pt, fill: dkg)[2\. When, where and how]
#v(-0.1em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  row-gutter: 0.15cm,
  field("Whose problem is it?", 1.4cm),
  field("When and where does it happen?", 1.4cm),
  field("How much is lost?", 1.4cm),
  field("What have farmers tried?", 1.4cm),
)

#text(weight: "bold", size: 9pt, fill: dkg)[3 and 4. Three explanations and the evidence to tell them apart]
#v(-0.2em)
#table(
  columns: (1.6fr, 1fr, 1.6fr, 1.3fr),
  stroke: 0.6pt + mdg,
  inset: 6pt,
  fill: (x, y) => if y == 0 { ltg } else { none },
  table.header(
    [*Explanation*], [*Lever*], [*What we would see if it is true*], [*How we check, and who*],
  ),
  ..range(3).map(_ => (block(height: 1.15cm), [], [], [])).flatten(),
)

#v(0.2em)
#text(weight: "bold", size: 9pt, fill: dkg)[Ask why five times, for the strongest explanation]
#v(-0.2em)
#table(
  columns: (1.4cm, 1fr),
  stroke: 0.6pt + mdg,
  inset: 6pt,
  ..range(5).map(i => (text(fill: dkg, weight: "bold")[Why?], block(height: 0.4cm))).flatten(),
)

#v(0.1em)
#field("The problem in one sentence, checked with farmers. Copy it to the case canvas", 1.5cm)
