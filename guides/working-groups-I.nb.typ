// Arbeidsgrupper I guide. Kurs i forsøksplanlegging, part of maniva.
// Build: quarto typst compile guides/working-groups-I.nb.typ guides/working-groups-I.nb.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")

#set document(title: "Arbeidsgrupper I. Er det rapporterte problemet det egentlige problemet?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Kurs i forsøksplanlegging #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) En del av maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() av #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "nb")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[KURS I FORSØKSPLANLEGGING · GRUPPEØKT · 60 MIN]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Arbeidsgrupper I]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Er det rapporterte problemet det egentlige problemet?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Dere drar hjem med]
    - Problemet i én setning, sjekket med bøndene
    - Beleggene som må samles inn før dere utformer et forsøk
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Hvem er i gruppen]
    - Bønder og fagfolk for én vekst og ett land
    - En fasilitator som holder tiden. Bøndene snakker først
    - En referent som fyller ut side 2. Side 3 viser et utfylt eksempel
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Ta med* casebeskrivelsen på én side, et flippover, tusjer og lapper.]

#v(1em)

#step("10 min", "Beskriv det rapporterte problemet")[
  Les problemet fra casebeskrivelsen, med bøndenes egne ord, og skriv det øverst på flippoveret. Ikke diskuter løsninger ennå.
]

#step("20 min", "Bøndene forklarer når, hvor og hvordan")[
  Bøndene svarer først, fagfolkene etterpå.
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.3cm,
    row-gutter: 0.15cm,
    [- Hvem sitt problem er det?],
    [- Når og hvor skjer det?],
    [- Hvor mye går tapt?],
    [- Hva har bøndene prøvd?],
  )
]

#step("20 min", "Finn tre alternative forklaringer")[
  Tegn problemtreet. Sett det rapporterte problemet på stammen, virkningene over og mulige årsaker under, én rot per kategori: *genetikk*, *driftspraksis*, *etter innhøsting*, *marked*. Spør så «hvorfor?» fem ganger for den sterkeste årsaken. Foredling er én kategori av fire.
  #v(0.1em)
  #card[
    #text(size: 8.5pt)[*Eksempel, korakan i Uganda.* Rapportert: kornet faller av, bøndene ber om kompakte aks. Funnet: akset tørkes på bar jord. Kategori: etter innhøsting, en presenning til tørking, ikke et foredlingsprogram.]
  ]
]

#step("10 min", "Bli enige om hvilke belegg som skiller dem")[
  For hver forklaring, spør hva dere ville sett om den var sann, og hvordan dere kan sjekke det: et feltbesøk, en kort spørreundersøkelse, eksisterende data eller en liten test. Bruk mer enn én metode. Fokusgrupper, spørreundersøkelser og feltdata kan peke på ulike begrensninger på de samme stedene.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Skriv resultatet med et verb dere kan bli ferdige med]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    [*Bruk* beskrive, vurdere, identifisere, sammenligne],
    [*Unngå* forstå, utforske, forbedre],
  )
  #v(-0.2em)
  #text(size: 8.5pt)[Det bekreftede problemet går inn i blokken «Utforsket og bekreftet problem» i case-lerretet. Arbeidsgrupper II starter derfra.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Les mer (EN).* Hall (2013) Just Enough Research, A Book Apart. van Asten et al. (2009) Experimental Agriculture, doi.org/10.1017/S0014479708006984. Kraaijvanger et al. (2015) Agronomy for Sustainable Development, doi.org/10.1007/s13593-014-0254-1.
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
    field("Vekst og land", 0.9cm, body: ex.at("crop", default: none)),
    field("Personer i gruppen (bønder, fagfolk)", 0.9cm, body: ex.at("people", default: none)),
  )

  #field("1. Det rapporterte problemet, med bøndenes ord", 1.5cm, body: ex.at("reported", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Når, hvor og hvordan]
  #v(-0.1em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    row-gutter: 0.15cm,
    field("Hvem sitt problem er det?", 1.7cm, body: ex.at("whose", default: none)),
    field("Når og hvor skjer det?", 1.7cm, body: ex.at("when", default: none)),
    field("Hvor mye går tapt?", 1.7cm, body: ex.at("loss", default: none)),
    field("Hva har bøndene prøvd?", 1.7cm, body: ex.at("tried", default: none)),
  )

  #v(0.3em)
  #text(weight: "bold", size: 9pt, fill: dkg)[3\. Spør hvorfor fem ganger, med det rapporterte problemet som start]
  #v(-0.2em)
  #table(
    columns: (1.9cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 7pt,
    ..range(5).map(i => (
      text(fill: dkg, weight: "bold")[Hvorfor?],
      block(height: 0.75cm, if ex.at("whys", default: none) != none { text(fill: bur, size: 9.5pt, style: "italic")[#ex.whys.at(i)] }),
    )).flatten(),
  )

  #v(0.3em)
  #field("4. Problemet i én setning, sjekket med bøndene, og beleggene som må samles inn. Skriv det inn i case-lerretet", 2.2cm, body: ex.at("validated", default: none))
]

#sheet("ARBEIDSGRUPPER I · ARBEIDSARK", "Vårt problem, sjekket med bøndene")

#pagebreak()

#sheet(
  "ARBEIDSGRUPPER I · ARBEIDSARK · EKSEMPEL",
  "Eksempel: fonio i Nigeria og Benin",
  note: [Bygget på historien om fonio i økt 05. Svarene viser hvordan en gruppe kan fylle ut arket. De er eksempler, ikke data.],
  ex: (
    crop: [Fonio, Nigeria og Benin],
    people: [Fonio-bønder, en planteforedler, to landbruksrådgivere],
    reported: [«Fonioen vår legger seg før innhøsting. Vi trenger sorter som ikke legger seg.»],
    whose: [Bønder med åpne jorder, uten trær eller hekker rundt],
    when: [Sent i sesongen, når toppene er tunge, på dager med sterk vind],
    loss: [Ikke målt ennå. Bøndene sier at planter som har lagt seg, er vanskelige å høste, og at korn går tapt på bakken],
    tried: [Å høste tidligere, og å binde plantene sammen i små deler av jordet],
    whys: (
      [Hvorfor mister bøndene fonio? Plantene legger seg før innhøsting.],
      [Hvorfor legger de seg? Sterk vind treffer veksten når toppene er tunge.],
      [Hvorfor treffer vinden så hardt? Jordene er åpne, uten noe som bremser vinden.],
      [Hvorfor er jordene åpne? Trær og hekker ble ryddet for å gi plass til veksten.],
      [Hvorfor ble de ikke erstattet? Ingen testet levegger som et alternativ sammen med bøndene.],
    ),
    validated: [Fonio legger seg hovedsakelig fordi åpne jorder er utsatt for sterk vind, ikke bare på grunn av sortene. Belegg som må samles inn: sammenlign legde på jorder med og uten trær i nærheten, og spør bøndene hvilke treslag de ville plantet som levegg.],
  ),
)
