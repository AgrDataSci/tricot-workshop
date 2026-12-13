// Vikundi vya kazi kwa zao I guide. Warsha ya Usanifu wa Majaribio, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-I.sw.typ guides/working-groups-by-crop-I.sw.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Vikundi vya kazi kwa zao I. Je, tatizo lililoripotiwa ndilo tatizo halisi?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Warsha ya Usanifu wa Majaribio #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Sehemu ya maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() kati ya #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "sw")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[WARSHA YA USANIFU WA MAJARIBIO · KAZI YA VIKUNDI · DAKIKA 60]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Vikundi vya kazi kwa zao I]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Je, tatizo lililoripotiwa ndilo tatizo halisi?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Matokeo yanayotarajiwa]
    - Tatizo katika sentensi moja, lililothibitishwa pamoja na wakulima
    - Ushahidi wa kukusanya kabla ya kusanifu jaribio
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Washiriki]
    - Wakulima na wataalamu wanaofanya kazi na zao lilelile katika nchi moja
    - Mwezeshaji anasimamia muda. Wakulima wanazungumza kwanza
    - Mwandishi wa kumbukumbu anajaza ukurasa wa 2. Mfano upo ukurasa wa 3
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Leteni* muhtasari wa ukurasa mmoja wa kesi, karatasi kubwa za kuandikia, kalamu na vikaratasi vya kubandika.]

#v(1em)

#step("10 min", "Elezeni tatizo lililoripotiwa")[
  Someni tatizo kutoka kwenye muhtasari kwa maneno ya wakulima na liandikeni juu ya karatasi kubwa. Jadilianeni kuhusu suluhisho baadaye.
]

#step("20 min", "Wakulima waeleze lini, wapi na jinsi gani")[
  Wakulima wajibu kwanza, halafu wataalamu.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3cm,
    row-gutter: 0.15cm,
    [- Tatizo linawakumba nani?],
    [- Linatokea lini na wapi?],
    [- Kiasi gani kinapotea?],
    [- Wakulima wamejaribu nini?],
  )
]

#step("20 min", "Tafuteni maelezo matatu mbadala")[
  Choreni mti wa tatizo. Andikeni tatizo kwenye shina, athari zake juu na sababu zinazowezekana chini. Tumia mzizi mmoja kwa kila kategoria: *vinasaba*, *usimamizi wa zao*, *baada ya mavuno* na *masoko*. Ulizeni «kwa nini?» mara tano, mkianzia sababu inayoonekana kuwa na uzito zaidi. Uboreshaji wa kijenetiki wa mazao ni kategoria moja kati ya nne.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Mfano, ulezi nchini Uganda.* Nafaka huanguka, na wakulima wanaomba masuke yenye vidole vilivyokaribiana. Masuke hukaushwa kwenye udongo wazi. Turubai ya kukaushia inaweza kusaidia.]
  ]
]

#step("10 min", "Kubalianeni kuhusu ushahidi wa kutofautisha maelezo")[
  Kwa kila maelezo, ulizeni mngetarajia kuona nini kama yangekuwa sahihi na jinsi ya kuyathibitisha: ziara shambani, utafiti mfupi, data zilizopo au jaribio dogo. Tumia zaidi ya njia moja. Majadiliano ya vikundi, tafiti na data za shambani zinaweza kubaini vikwazo tofauti katika maeneo yaleyale.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Andikeni matokeo kwa kitenzi kinachoeleza kazi dhahiri]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    [*Tumieni* eleza, tathmini, tambua, linganisha],
    [*Epukeni* elewa, chunguza, boresha],
  )
  #v(-0.2em)
  #text(size: 8.5pt)[Andikeni tatizo lililothibitishwa katika sehemu ya «Tatizo lililochunguzwa na kuthibitishwa» kwenye kiolezo cha kesi. Hapo ndipo Vikundi vya kazi kwa zao II vitaanzia.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Someni zaidi.* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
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
    field("Zao na nchi", 0.9cm, body: ex.at("crop", default: none)),
    field("Washiriki (wakulima, wataalamu)", 0.9cm, body: ex.at("people", default: none)),
  )

  #field("1. Tatizo lililoripotiwa, kwa maneno ya wakulima", 1.5cm, body: ex.at("reported", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Lini, wapi na jinsi gani]
  #v(-0.1em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    row-gutter: 0.15cm,
    field("Tatizo linawakumba nani?", 1.7cm, body: ex.at("whose", default: none)),
    field("Linatokea lini na wapi?", 1.7cm, body: ex.at("when", default: none)),
    field("Kiasi gani kinapotea?", 1.7cm, body: ex.at("loss", default: none)),
    field("Wakulima wamejaribu nini?", 1.7cm, body: ex.at("tried", default: none)),
  )

  #v(0.3em)
  #text(weight: "bold", size: 9pt, fill: dkg)[3\. Ulizeni kwa nini mara tano, mkianzia tatizo lililoripotiwa]
  #v(-0.2em)
  #table(
    columns: (2cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 7pt,
    ..range(5).map(i => (
      text(fill: dkg, weight: "bold")[Kwa nini?],
      block(height: 0.95cm, if ex.at("whys", default: none) != none { text(fill: bur, size: 9.5pt, style: "italic")[#ex.whys.at(i)] }),
    )).flatten(),
  )

  #v(0.3em)
  #field("4. Tatizo lililothibitishwa katika sentensi moja na ushahidi wa kukusanya. Nakilini kwenye kiolezo cha kesi", 2.2cm, body: ex.at("validated", default: none))
]

#sheet("VIKUNDI VYA KAZI KWA ZAO I · KARATASI YA KAZI", "Tatizo letu, lililothibitishwa pamoja na wakulima")

#pagebreak()

#sheet(
  "VIKUNDI VYA KAZI KWA ZAO I · KARATASI YA KAZI · MFANO",
  "Mfano: fonio nchini Nigeria na Benin",
  note: [Mfano unatokana na kesi ya fonio katika kipindi cha 05. Majibu yanaonyesha jinsi ya kujaza karatasi.],
  ex: (
    crop: [Fonio, Nigeria na Benin],
    people: [Wakulima wa fonio, mtaalamu wa uboreshaji wa kijenetiki wa mazao na maafisa ugani wawili],
    reported: [«Mimea yetu ya fonio huanguka kabla ya kuvuna. Tunahitaji aina zinazostahimili kuanguka.»],
    whose: [Wakulima wenye mashamba ya wazi yasiyozungukwa na miti au ua wa vichaka],
    when: [Mwishoni mwa msimu, panapokuwa na upepo mkali na masuke yakiwa mazito],
    loss: [Hasara bado haijapimwa. Mimea iliyoanguka ni migumu kuvuna, na nafaka huanguka chini],
    tried: [Kuvuna mapema na kufunga mimea pamoja katika sehemu ndogo za shamba],
    whys: (
      [Kwa nini wakulima hupoteza fonio? Mimea huanguka kabla ya kuvuna.],
      [Kwa nini mimea huanguka? Upepo mkali huipiga wakati masuke ni mazito.],
      [Kwa nini upepo una nguvu hivyo? Hakuna kinachoupunguza karibu na mashamba.],
      [Kwa nini mashamba yako wazi? Miti na vichaka viliondolewa ili kupanda mazao.],
      [Kwa nini havikurudishwa? Hakuna aliyejaribu vizuia upepo pamoja na wakulima.],
    ),
    validated: [Kuanguka kwa fonio kunategemea aina na hasa upepo mkali kwenye mashamba ya wazi. Linganisheni mashamba yenye miti karibu na yale yasiyo nayo. Waulizeni wakulima ni spishi zipi za miti wangepanda kuzuia upepo.],
  ),
)
