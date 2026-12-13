// Working groups by crop I guide. Experimental Design Workshop, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-I.typ guides/working-groups-by-crop-I.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Working groups by crop I. Is the reported problem the real problem?", author: "Kauê de Sousa")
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

#let bur = rgb("#6b4044")
#let field(label, height, body: none) = block(width: 100%, below: 0.8em, breakable: false)[
  #text(weight: "bold", size: 9pt, fill: dkg)[#label]
  #v(-0.25em)
  #rect(width: 100%, height: height, stroke: 0.6pt + mdg, radius: 4pt, inset: 7pt)[
    #if body != none { text(fill: bur, size: 9.5pt, style: "italic")[#body] }
  ]
]

// Page 1. The guide

#text(size: 8.5pt, fill: mdg, weight: "bold")[EXPERIMENTAL DESIGN WORKSHOP · GROUP SESSION · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Working groups by crop I]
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
    #text(weight: "bold", fill: dkg)[Who is in the group]
    - Farmers and technical staff of one crop and country
    - A facilitator who keeps time. Farmers speak first
    - A note taker who fills page 2. Page 3 shows a filled example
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
  Draw the problem tree. Put the reported problem on the trunk, its effects above and possible causes below, one root per category: *genetics*, *management*, *post-harvest*, *markets*. Then ask "why?" five times for the strongest cause. Breeding is one category among four.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Example, finger millet in Uganda.* Reported: grain falls, farmers ask for compact fingers. Found: heads are dried on bare soil. Category: post-harvest, a tarp for drying, not a breeding pipeline.]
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
  #text(size: 8.5pt)[The validated problem goes to the block "Explored and validated problem" of the case canvas. Working groups by crop II starts from it.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Read more.* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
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
    field("Crop and country", 0.9cm, body: ex.at("crop", default: none)),
    field("People in the group (farmers, staff)", 0.9cm, body: ex.at("people", default: none)),
  )

  #field("1. The reported problem, in the farmers' words", 1.5cm, body: ex.at("reported", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. When, where and how]
  #v(-0.1em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    row-gutter: 0.15cm,
    field("Whose problem is it?", 1.7cm, body: ex.at("whose", default: none)),
    field("When and where does it happen?", 1.7cm, body: ex.at("when", default: none)),
    field("How much is lost?", 1.7cm, body: ex.at("loss", default: none)),
    field("What have farmers tried?", 1.7cm, body: ex.at("tried", default: none)),
  )

  #v(0.3em)
  #text(weight: "bold", size: 9pt, fill: dkg)[3\. Ask why five times, starting from the reported problem]
  #v(-0.2em)
  #table(
    columns: (1.4cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 7pt,
    ..range(5).map(i => (
      text(fill: dkg, weight: "bold")[Why?],
      block(height: 0.75cm, if ex.at("whys", default: none) != none { text(fill: bur, size: 9.5pt, style: "italic")[#ex.whys.at(i)] }),
    )).flatten(),
  )

  #v(0.3em)
  #field("4. The problem in one sentence, checked with farmers, and the evidence to collect. Copy it to the case canvas", 2.2cm, body: ex.at("validated", default: none))
]

#sheet("WORKING GROUPS BY CROP I · WORKSHEET", "Our problem, checked with farmers")

#pagebreak()

#sheet(
  "WORKING GROUPS BY CROP I · WORKSHEET · EXAMPLE",
  "Example: fonio in Nigeria and Benin",
  note: [Built on the fonio story in session 05. The answers show how a group might fill the sheet. They are illustrative, not data.],
  ex: (
    crop: [Fonio, Nigeria and Benin],
    people: [Fonio farmers, a breeder, two extension officers],
    reported: ["Our fonio falls over before harvest. We need varieties that do not lodge."],
    whose: [Farmers whose fields are open, with no trees or hedges around them],
    when: [Late in the season, when the panicles are heavy, on days with strong wind],
    loss: [Not measured yet. Farmers say lodged plants are hard to harvest and grain is lost on the ground],
    tried: [Harvesting earlier, and tying plants together in small parts of the field],
    whys: (
      [Why do farmers lose fonio? The plants lodge before harvest.],
      [Why do they lodge? Strong winds hit the crop when the panicles are heavy.],
      [Why do the winds hit so hard? The fields are open, with nothing to slow the wind.],
      [Why are the fields open? Trees and hedges were cleared to make room for crops.],
      [Why were they not replaced? Nobody tested windbreaks with farmers as an option.],
    ),
    validated: [Fonio lodges mainly because open fields are exposed to strong winds, not only because of the varieties. Evidence to collect: compare lodging in fields with and without trees nearby, and ask farmers which tree species they would plant as windbreaks.],
  ),
)
