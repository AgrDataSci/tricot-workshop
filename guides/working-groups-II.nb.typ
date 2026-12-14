// Arbeidsgrupper II guide. Kurs i forsøksplanlegging, part of maniva.
// Build: quarto typst compile guides/working-groups-II.nb.typ guides/working-groups-II.nb.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#set document(title: "Arbeidsgrupper II. Hvilke alternativer kan løse det, og hva spør vi om?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.4cm, bottom: 1.6cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Kurs i forsøksplanlegging #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) En del av maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() av #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "nb")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[KURS I FORSØKSPLANLEGGING · GRUPPEØKT · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Arbeidsgrupper II]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Hvilke alternativer kan løse det, og hva spør vi om?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Dere drar hjem med]
    - Alternativer rangert i fire kategorier
    - Et utkast til produktprofil og ett forskningsspørsmål
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Hvem er i gruppen]
    - Den samme gruppen som i den første økten
    - En fasilitator som holder tiden. Bøndene snakker først
    - En referent som fyller ut side 2. Side 3 viser et utfylt eksempel
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Ta med* arbeidsarket fra arbeidsgrupper I, casebeskrivelsen, et flippover, tusjer og lapper.]

#v(1em)

#step("10 min", "Formuler problemet på nytt")[
  Les det bekreftede problemet fra arbeidsgrupper I høyt. Sjekk at gruppen fortsatt er enig i det, i én setning.
]

#step("20 min", "Kartlegg og ranger alternativene")[
  List opp alternativer for hver kategori: *sorter*, *driftspraksis*, *etter innhøsting*, *marked*. Ranger de tre beste etter forventet effekt, kostnad og hvor snart bøndene kan ta dem i bruk. Merk dem tricot kan teste, alternativer bøndene kan sammenligne side om side på sine egne gårder eller tallerkener.
]

#step("15 min", "Velg egenskaper bøndene kan vurdere")[
  Nevn segmentet dere tjener og egenskapene andre segmenter ikke kan miste. Velg opptil ti egenskaper, merk hver som nødvendig eller fint å ha, og nevn referansen, sorten eller produktet markedet bruker nå.
  #v(0.1em)
  #card[#text(size: 8.5pt)[*Endrer seg ofte med miljøet* tørke, varme, sykdommer, modning, avling. De krever mange gårder. *Ofte stabile* farge, frøstørrelse, smak, salgbarhet.]]
]

#step("15 min", "Skriv forskningsspørsmålet")[
  Fyll inn setningen nedenfor med segmentet, egenskapene og sonene. Velg så forsøkstypen og målesorten, blant de fire forsøkstypene i økt 11.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Ett forskningsspørsmål per forsøk]
  #v(-0.2em)
  #align(center)[#text(size: 11.5pt, weight: "bold", fill: dkg)[Hvilke alternativer foretrekker [brukere] for [egenskaper] i [soner]?]]
  #v(-0.2em)
  #text(size: 8.5pt)[Alternativene går inn i blokken «Mulige veier videre» i case-lerretet, spørsmålet i «Forskningsspørsmål». Planleggingen starter derfra.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Les mer (EN).* Ragot et al. (2018) GBI Working Paper 2, hdl.handle.net/10568/91275. McGuire et al. (2024) Agricultural Systems, doi.org/10.1016/j.agsy.2024.103866. Chase et al. (2026) Product testing with users in agriculture and food, doi.org/10.5281/zenodo.20042955.
]

#pagebreak()

#let categories = ("Sorter", "Driftspraksis", "Etter innhøsting", "Marked")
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
    field("Vekst og land", 0.85cm * sc, body: ex.at("crop", default: none)),
    field("Personer i gruppen (bønder, fagfolk)", 0.85cm * sc, body: ex.at("people", default: none)),
  )

  #field("1. Det bekreftede problemet, fra arbeidsgrupper I", 1.0cm * sc, body: ex.at("problem", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Alternativer etter kategori. Ranger de tre beste]
  #v(-0.2em)
  #table(
    columns: (2.5cm, 1fr, 1.4cm, 2.4cm),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Kategori], head[Alternativer], head[Rang], head[Kan tricot teste?],
    ..range(4).map(i => {
      let r = ex.at("options", default: ((none, none, none), (none, none, none), (none, none, none), (none, none, none))).at(i)
      (text(weight: "bold", fill: dkg, size: 9pt)[#categories.at(i)], block(height: 0.7cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)))
    }).flatten(),
  )

  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("3. Segmentet vi tjener", 1.0cm * sc, body: ex.at("serve", default: none)),
    field("Segmenter å følge med på, og egenskapene de ikke kan miste", 1.0cm * sc, body: ex.at("monitor", default: none)),
  )

  #text(weight: "bold", size: 9pt, fill: dkg)[4\. Utkast til produktprofil, opptil ti egenskaper]
  #v(-0.2em)
  #table(
    columns: (1fr, 2.6cm, 2.8cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Egenskap], head[Nødvendig eller fint], head[Referanse], head[Mål],
    ..range(6).map(i => {
      let r = ex.at("profile", default: range(6).map(_ => (none, none, none, none))).at(i)
      (block(height: 0.42cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)), ans(r.at(3)))
    }).flatten(),
  )

  #v(0.2em)
  #field("5. Forskningsspørsmål. Hvilke alternativer foretrekker [brukere] for [egenskaper] i [soner]?", 1.25cm * sc, body: ex.at("rq", default: none))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Forsøkstype", 0.85cm * sc, body: ex.at("type", default: none)),
    field("Målesort", 0.85cm * sc, body: ex.at("check", default: none)),
  )
]

#sheet("ARBEIDSGRUPPER II · ARBEIDSARK", "Våre alternativer og vårt forskningsspørsmål")

#pagebreak()

#sheet(
  "ARBEIDSGRUPPER II · ARBEIDSARK · EKSEMPEL",
  "Eksempel: fonio i Nigeria og Benin",
  note: [Følger eksemplet med fonio fra arbeidsgrupper I. Svarene viser hvordan en gruppe kan fylle ut arket. De er eksempler, ikke data.],
  ex: (
    crop: [Fonio, Nigeria og Benin],
    people: [Fonio-bønder, en planteforedler, to landbruksrådgivere],
    problem: [Fonio legger seg hovedsakelig fordi åpne jorder er utsatt for sterk vind, ikke bare på grunn av sortene.],
    options: (
      ([Kortere innsamlinger med stive strå fra genbanken], [2], [Ja]),
      ([Trær og hekker som levegg. Tidligere såing], [1], [Såing ja, trær tar år]),
      ([Høste før full modning, tørke på presenning], [3], [Nei]),
      ([Kjøpere som betaler mer for rent korn], [], [Nei]),
    ),
    serve: [Kvinner og menn som dyrker fonio for salg på åpne jorder],
    monitor: [Kvinner som avskaller fonio. Lett avskalling, hvitt korn],
    profile: (
      ([Motstand mot legde], [Nødvendig], [Lokal sort], [Mindre legde]),
      ([Plantehøyde], [Nødvendig], [Lokal sort], [Kortere]),
      ([Kornavling], [Nødvendig], [Lokal sort], [Minst like høy]),
      ([Lett avskalling], [Nødvendig], [Lokal sort], [Minst like lett]),
      ([Modning], [Fint], [Lokal sort], [Samme eller tidligere]),
      ([Kornfarge], [Fint], [Lokal sort], [Hvit]),
    ),
    rq: [Hvilke fonio-innsamlinger foretrekker kvinnelige og mannlige bønder med åpne jorder for legde, avling og lett avskalling i fonio-sonene i Nigeria og Benin?],
    type: [Før foredling, genbank],
    check: [Tre lokale sorter bøndene dyrker nå],
  ),
)
