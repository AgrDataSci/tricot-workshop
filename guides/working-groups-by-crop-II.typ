// Working groups by crop II guide. Experimental Design Workshop, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-II.typ guides/working-groups-by-crop-II.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#set document(title: "Working groups by crop II. Which options could solve it, and what do we ask?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.4cm, bottom: 1.6cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Experimental Design Workshop #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Part of maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display("1 of 1", both: true)
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "en")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[EXPERIMENTAL DESIGN WORKSHOP · GROUP SESSION · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Working groups by crop II]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Which options could solve it, and what do we ask?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[You leave with]
    - Options ranked across four categories
    - A draft product profile and one research question
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Who is in the group]
    - The same group as in the first session
    - A facilitator who keeps time. Farmers speak first
    - A note taker who fills page 2. Page 3 shows a filled example
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Bring* the Working groups by crop I worksheet, the case brief, a flip chart, markers and sticky notes.]

#v(1em)

#step("10 min", "Restate the problem")[
  Read the validated problem from Working groups by crop I aloud. Check that the group still agrees with it, in one sentence.
]

#step("20 min", "Map and rank options")[
  List options for each category: *varieties*, *management*, *post-harvest*, *markets*. Rank the best three by expected effect, cost and how soon farmers could use them. Mark the ones tricot can test, options farmers can compare side by side on their own farms or plates.
]

#step("15 min", "Choose traits farmers can judge")[
  Name the segment you serve and the traits other segments cannot lose. Pick up to ten traits, mark each essential or nice to have, and name the benchmark, the variety or product the market uses now.
  #v(0.1em)
  #card[#text(size: 8.5pt)[*Often shift with the environment* drought, heat, diseases, maturity, yield. They need many farms. *Often stable* colour, seed size, taste, marketability.]]
]

#step("15 min", "Write the research question")[
  Fill the sentence below with the segment, the traits and the zones. Then choose the trial type and the check, from the four types of trials in session 11.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[One research question per trial]
  #v(-0.2em)
  #align(center)[#text(size: 11.5pt, weight: "bold", fill: dkg)[Which options do [users] prefer for [traits] in [zones]?]]
  #v(-0.2em)
  #text(size: 8.5pt)[The options go to the block "Candidate pathways" of the case canvas, the question to "Research questions". Planning starts from them.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Read more.* Ragot et al. (2018) GBI Working Paper 2, hdl.handle.net/10568/91275. McGuire et al. (2024) Agricultural Systems, doi.org/10.1016/j.agsy.2024.103866. Chase et al. (2026) Product testing with users in agriculture and food, doi.org/10.5281/zenodo.20042955.
]

#pagebreak()

#let categories = ("Varieties", "Management", "Post-harvest", "Markets")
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
    field("Crop and country", 0.85cm * sc, body: ex.at("crop", default: none)),
    field("People in the group (farmers, staff)", 0.85cm * sc, body: ex.at("people", default: none)),
  )

  #field("1. The validated problem, from Working groups by crop I", 1.0cm * sc, body: ex.at("problem", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Options by category. Rank the best three]
  #v(-0.2em)
  #table(
    columns: (2.5cm, 1fr, 1.4cm, 2.4cm),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Category], head[Options], head[Rank], head[tricot can test?],
    ..range(4).map(i => {
      let r = ex.at("options", default: ((none, none, none), (none, none, none), (none, none, none), (none, none, none))).at(i)
      (text(weight: "bold", fill: dkg, size: 9pt)[#categories.at(i)], block(height: 0.7cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)))
    }).flatten(),
  )

  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("3. The segment we serve", 1.0cm * sc, body: ex.at("serve", default: none)),
    field("Segments to monitor, and the traits they cannot lose", 1.0cm * sc, body: ex.at("monitor", default: none)),
  )

  #text(weight: "bold", size: 9pt, fill: dkg)[4\. Draft product profile, up to ten traits]
  #v(-0.2em)
  #table(
    columns: (1fr, 2.6cm, 2.8cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Trait], head[Essential or nice], head[Benchmark], head[Target],
    ..range(6).map(i => {
      let r = ex.at("profile", default: range(6).map(_ => (none, none, none, none))).at(i)
      (block(height: 0.42cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)), ans(r.at(3)))
    }).flatten(),
  )

  #v(0.2em)
  #field("5. Research question. Which options do [users] prefer for [traits] in [zones]?", 1.25cm * sc, body: ex.at("rq", default: none))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Trial type", 0.85cm * sc, body: ex.at("type", default: none)),
    field("Check", 0.85cm * sc, body: ex.at("check", default: none)),
  )
]

#sheet("WORKING GROUPS BY CROP II · WORKSHEET", "Our options and research question")

#pagebreak()

#sheet(
  "WORKING GROUPS BY CROP II · WORKSHEET · EXAMPLE",
  "Example: fonio in Nigeria and Benin",
  note: [Follows the fonio example of Working groups by crop I. The answers show how a group might fill the sheet. They are illustrative, not data.],
  ex: (
    crop: [Fonio, Nigeria and Benin],
    people: [Fonio farmers, a breeder, two extension officers],
    problem: [Fonio lodges mainly because open fields are exposed to strong winds, not only because of the varieties.],
    options: (
      ([Shorter, stiff-stemmed accessions from the genebank], [2], [Yes]),
      ([Windbreak trees and hedges. Earlier sowing], [1], [Sowing yes, trees take years]),
      ([Harvest before full maturity, dry on tarps], [3], [No]),
      ([Buyers who pay more for clean grain], [], [No]),
    ),
    serve: [Women and men who grow fonio for sale in open fields],
    monitor: [Women who dehull fonio. Easy dehulling, white grain],
    profile: (
      ([Lodging resistance], [Essential], [Local variety], [Less lodging]),
      ([Plant height], [Essential], [Local variety], [Shorter]),
      ([Grain yield], [Essential], [Local variety], [At least equal]),
      ([Ease of dehulling], [Essential], [Local variety], [At least equal]),
      ([Maturity], [Nice], [Local variety], [Same or earlier]),
      ([Grain colour], [Nice], [Local variety], [White]),
    ),
    rq: [Which fonio accessions do women and men farmers with open fields prefer for lodging, yield and ease of dehulling in the fonio zones of Nigeria and Benin?],
    type: [Pre-breeding, genebank],
    check: [Three local varieties farmers grow now],
  ),
)
