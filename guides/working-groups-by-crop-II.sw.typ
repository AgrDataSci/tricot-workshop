// Vikundi vya kazi kwa zao II guide. Warsha ya Usanifu wa Majaribio, part of maniva.
// Build: quarto typst compile guides/working-groups-by-crop-II.sw.typ guides/working-groups-by-crop-II.sw.pdf

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ltg2 = rgb("#cfdcca")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#set document(title: "Vikundi vya kazi kwa zao II. Chaguo zipi zinaweza kulitatua, na tuulize nini?", author: "Kauê de Sousa")
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.4cm, bottom: 1.6cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Warsha ya Usanifu wa Majaribio #h(0.4em)·#h(0.4em) agrdatasci.github.io/tricot-workshop #h(0.4em)·#h(0.4em) Sehemu ya maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display() kati ya #counter(page).final().first()
  ],
)
#set text(font: "Inter", size: 10pt, fill: ink, lang: "sw")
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

#text(size: 8.5pt, fill: mdg, weight: "bold")[WARSHA YA USANIFU WA MAJARIBIO · KAZI YA VIKUNDI · DAKIKA 60]
#v(-0.2em)
#text(size: 20pt, weight: "bold")[Vikundi vya kazi kwa zao II]
#v(-0.5em)
#text(size: 13pt, fill: dkg, weight: "bold")[Chaguo zipi zinaweza kulitatua, na tuulize nini?]

#v(0.3em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.4cm,
  card[
    #text(weight: "bold", fill: dkg)[Matokeo yanayotarajiwa]
    - Chaguo zilizopangwa kwa daraja katika kategoria nne
    - Rasimu ya wasifu wa bidhaa na swali moja la utafiti
  ],
  card(fill: ltg2)[
    #text(weight: "bold", fill: dkg)[Washiriki]
    - Kikundi kilekile cha kipindi cha kwanza
    - Mwezeshaji anasimamia muda. Wakulima wanazungumza kwanza
    - Mwandishi wa kumbukumbu anajaza ukurasa wa 2. Mfano upo ukurasa wa 3
  ],
)

#v(0.2em)
#text(size: 8.5pt, fill: gry)[*Leteni* karatasi ya Vikundi vya kazi kwa zao I, muhtasari wa kesi, karatasi kubwa za kuandikia, kalamu na vikaratasi vya kubandika.]

#v(1em)

#step("10 min", "Rudieni tatizo")[
  Someni kwa sauti tatizo lililothibitishwa katika Vikundi vya kazi kwa zao I. Hakikisheni kikundi bado kinakubaliana nalo, katika sentensi moja.
]

#step("20 min", "Orodhesheni na pangeni chaguo")[
  Orodhesheni chaguo kwa kila kategoria: *aina*, *usimamizi*, *baada ya mavuno*, *masoko*. Pangeni chaguo tatu bora kwa matokeo yanayotarajiwa, gharama na jinsi wakulima wanavyoweza kuzitumia mapema. Wekeni alama kwenye zile ambazo tricot inaweza kupima, chaguo ambazo wakulima hulinganisha bega kwa bega shambani au sahanini.
]

#step("15 min", "Chagueni sifa ambazo wakulima wanaweza kuzipima")[
  Tajeni kundi mnalolihudumia na sifa ambazo makundi mengine hayawezi kuzikosa. Chagueni hadi sifa kumi, wekeni alama kama ni ya lazima au ya ziada, na tajeni kigezo, aina au bidhaa inayotumika sokoni sasa.
  #v(0.1em)
  #card[#text(size: 8.5pt)[*Mara nyingi hubadilika kulingana na mazingira* ukame, joto, magonjwa, muda wa kukomaa, mavuno. Zinahitaji mashamba mengi. *Mara nyingi hazibadiliki* rangi, ukubwa wa mbegu, ladha, uuzikaji.]]
]

#step("15 min", "Andikeni swali la utafiti")[
  Jazeni sentensi hapa chini kwa kundi, sifa na kanda. Kisha chagueni aina ya jaribio na kigezo, kutoka aina nne za majaribio za kipindi cha 11.
]

#v(0.6em)
#card(fill: ltg2)[
  #text(weight: "bold", fill: dkg)[Swali moja la utafiti kwa kila jaribio]
  #v(-0.2em)
  #align(center)[#text(size: 11.5pt, weight: "bold", fill: dkg)[[Watumiaji] wanapendelea chaguo zipi kwa [sifa] katika [kanda]?]]
  #v(-0.2em)
  #text(size: 8.5pt)[Chaguo zinaenda kwenye sehemu «Njia zinazowezekana» ya kiolezo cha kesi, na swali kwenye «Maswali ya utafiti». Upangaji unaanzia hapo.]
]

#v(1fr)
#text(size: 7.5pt, fill: gry)[
  *Soma zaidi.* Ragot et al. (2018) GBI Working Paper 2, hdl.handle.net/10568/91275. McGuire et al. (2024) Agricultural Systems, doi.org/10.1016/j.agsy.2024.103866. Chase et al. (2026) Product testing with users in agriculture and food, doi.org/10.5281/zenodo.20042955.
]

#pagebreak()

#let categories = ("Aina", "Usimamizi", "Baada ya mavuno", "Masoko")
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
    field("Zao na nchi", 0.85cm * sc, body: ex.at("crop", default: none)),
    field("Washiriki (wakulima, wataalamu)", 0.85cm * sc, body: ex.at("people", default: none)),
  )

  #field("1. Tatizo lililothibitishwa, kutoka Vikundi vya kazi kwa zao I", 1.0cm * sc, body: ex.at("problem", default: none))

  #text(weight: "bold", size: 9pt, fill: dkg)[2\. Chaguo kwa kila kategoria. Pangeni tatu bora]
  #v(-0.2em)
  #table(
    columns: (2.5cm, 1fr, 1.4cm, 2.4cm),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Kategoria], head[Chaguo], head[Daraja], head[tricot inaweza kupima?],
    ..range(4).map(i => {
      let r = ex.at("options", default: ((none, none, none), (none, none, none), (none, none, none), (none, none, none))).at(i)
      (text(weight: "bold", fill: dkg, size: 9pt)[#categories.at(i)], block(height: 0.7cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)))
    }).flatten(),
  )

  #v(0.2em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("3. Kundi tunalolihudumia", 1.0cm * sc, body: ex.at("serve", default: none)),
    field("Makundi ya kufuatilia, na sifa wasizoweza kuzikosa", 1.0cm * sc, body: ex.at("monitor", default: none)),
  )

  #text(weight: "bold", size: 9pt, fill: dkg)[4\. Rasimu ya wasifu wa bidhaa, hadi sifa kumi]
  #v(-0.2em)
  #table(
    columns: (1fr, 2.6cm, 2.8cm, 1fr),
    stroke: 0.6pt + mdg,
    inset: 5pt,
    fill: (_, y) => if y == 0 { dkg },
    head[Sifa], head[Lazima au ziada], head[Kigezo], head[Lengo],
    ..range(6).map(i => {
      let r = ex.at("profile", default: range(6).map(_ => (none, none, none, none))).at(i)
      (block(height: 0.42cm * sc, ans(r.at(0))), ans(r.at(1)), ans(r.at(2)), ans(r.at(3)))
    }).flatten(),
  )

  #v(0.2em)
  #field("5. Swali la utafiti. [Watumiaji] wanapendelea chaguo zipi kwa [sifa] katika [kanda]?", 1.25cm * sc, body: ex.at("rq", default: none))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.4cm,
    field("Aina ya jaribio", 0.85cm * sc, body: ex.at("type", default: none)),
    field("Kigezo", 0.85cm * sc, body: ex.at("check", default: none)),
  )
]

#sheet("VIKUNDI VYA KAZI KWA ZAO II · KARATASI YA KAZI", "Chaguo zetu na swali la utafiti")

#pagebreak()

#sheet(
  "VIKUNDI VYA KAZI KWA ZAO II · KARATASI YA KAZI · MFANO",
  "Mfano: fonio nchini Nigeria na Benin",
  note: [Unaendeleza mfano wa fonio wa Vikundi vya kazi kwa zao I. Majibu yanaonyesha jinsi ya kujaza karatasi. Si data.],
  ex: (
    crop: [Fonio, Nigeria na Benin],
    people: [Wakulima wa fonio, mtaalamu wa uboreshaji wa kijenetiki wa mazao na maafisa ugani wawili],
    problem: [Fonio huanguka hasa kwa sababu mashamba ya wazi hupigwa na upepo mkali, si kwa sababu ya aina pekee.],
    options: (
      ([Aina fupi zenye mashina magumu kutoka benki ya jeni], [2], [Ndiyo]),
      ([Miti na uzio wa kuzuia upepo. Kupanda mapema], [1], [Kupanda ndiyo, miti huchukua miaka]),
      ([Kuvuna kabla ya kukomaa kabisa, kukausha juu ya turubai], [3], [Hapana]),
      ([Wanunuzi wanaolipa zaidi kwa nafaka safi], [], [Hapana]),
    ),
    serve: [Wanawake na wanaume wanaolima fonio kwa kuuza katika mashamba ya wazi],
    monitor: [Wanawake wanaokoboa fonio. Kukoboa kwa urahisi, nafaka nyeupe],
    profile: (
      ([Kustahimili kuanguka], [Lazima], [Aina ya kienyeji], [Kuanguka kidogo]),
      ([Urefu wa mmea], [Lazima], [Aina ya kienyeji], [Fupi zaidi]),
      ([Mavuno ya nafaka], [Lazima], [Aina ya kienyeji], [Angalau sawa]),
      ([Urahisi wa kukoboa], [Lazima], [Aina ya kienyeji], [Angalau sawa]),
      ([Muda wa kukomaa], [Ziada], [Aina ya kienyeji], [Sawa au mapema]),
      ([Rangi ya nafaka], [Ziada], [Aina ya kienyeji], [Nyeupe]),
    ),
    rq: [Wakulima wanawake na wanaume wenye mashamba ya wazi wanapendelea aina zipi za fonio kwa kuanguka, mavuno na kukoboa katika kanda za fonio za Nigeria na Benin?],
    type: [Uboreshaji wa awali, benki ya jeni],
    check: [Aina tatu za kienyeji zinazolimwa sasa],
  ),
)
