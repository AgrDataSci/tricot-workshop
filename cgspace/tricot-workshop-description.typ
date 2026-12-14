// Description of the workshop for CGSpace. Experimental Design Workshop, part of maniva.
//
// CGSpace keeps a static PDF. The materials live on GitHub and change after
// each workshop, so this record describes them and points to the living
// repository. Title, authors, keywords, licence, links and the DOI come from
// CITATION.cff, and the funders from .zenodo.json, so the PDF follows them.
//
// At each release, add the Zenodo concept DOI, version and date-released to
// CITATION.cff, then rebuild from the repository root:
//   quarto typst compile --root . cgspace/tricot-workshop-description.typ cgspace/tricot-workshop-description.pdf

#let cff = yaml("/CITATION.cff")
#let zen = json("/.zenodo.json")

#let dkg = rgb("#34512f")
#let mdg = rgb("#5f7f58")
#let ltg = rgb("#e6ede3")
#let ink = rgb("#18231a")
#let gry = rgb("#4b5a4e")
#let bur = rgb("#6b4044")

#let doi = cff.at("doi", default: none)
#let version = cff.at("version", default: none)
#let released = cff.at("date-released", default: none)
#let year = if released != none { str(released).slice(0, 4) } else { "2026" }
#let repo = cff.at("repository-code")
#let site = cff.at("url")
#let bare(u) = u.replace("https://", "").trim("/", at: end)

#let missing(what) = text(fill: bur, weight: "bold")[#what added at release]

#set document(title: cff.title, author: cff.authors.map(a => a.at("given-names") + " " + a.at("family-names")))
#set page(
  paper: "a4",
  margin: (x: 1.8cm, top: 1.6cm, bottom: 1.8cm),
  footer: context [
    #set text(size: 7.5pt, fill: gry)
    Experimental Design Workshop #h(0.4em)·#h(0.4em) #bare(repo) #h(0.4em)·#h(0.4em) Part of maniva #h(0.4em)·#h(0.4em) CC BY 4.0
    #h(1fr) #counter(page).display("1 of 1", both: true)
  ],
)
#set text(font: "Inter", size: 9.5pt, fill: ink, lang: "en")
#set par(leading: 0.55em, justify: false)
#show link: set text(fill: dkg)

#let head(body) = block(above: 1.1em, below: 0.5em)[#text(size: 11pt, weight: "bold", fill: dkg)[#body]]
#let card(fill: ltg, body) = block(fill: fill, radius: 6pt, inset: 10pt, width: 100%, body)

// Affiliations, numbered in order of first appearance
#let affs = ()
#for a in cff.authors {
  for p in a.affiliation.split("; ") {
    if p not in affs { affs.push(p) }
  }
}

#text(size: 8.5pt, fill: mdg, weight: "bold")[TRAINING MATERIAL · DESCRIPTION OF A LIVING RESOURCE]
#v(-0.2em)
#text(size: 19pt, weight: "bold")[#cff.title.split(". ").at(0)]
#v(-0.55em)
#text(size: 12.5pt, fill: dkg, weight: "bold")[#cff.title.split(". ").slice(1).join(". ")]

#v(0.2em)
#{
  let names = cff.authors.map(a => {
    let nums = a.affiliation.split("; ").map(p => str(affs.position(x => x == p) + 1))
    [#a.at("given-names") #a.at("family-names")#super(nums.join(","))]
  })
  text(size: 10pt)[#names.join(", ")]
}
#v(-0.3em)
#text(size: 8pt, fill: gry)[#affs.enumerate().map(((i, p)) => [#super(str(i + 1))#p]).join(h(0.8em))]

#v(0.4em)
#figure(image("/assets/img/photos/tricot-collage.jpg", width: 100%))
#v(-0.7em)
#text(size: 7pt, fill: gry)[Photos: Krishnasis Ghosh, Neil Palmer, Jonathan Steinke]

#v(0.3em)
#card[
  #text(weight: "bold", fill: dkg)[This record describes materials that keep changing.]
  The slides, guides and scripts live on GitHub and improve after each workshop. Open the repository for the current version. The repository stays the permanent home, and its front page always links to the website, wherever the website is hosted.

  #v(0.2em)
  #grid(
    columns: (3.4cm, 1fr),
    row-gutter: 0.55em,
    text(weight: "bold")[Repository], link(repo)[#bare(repo)],
    text(weight: "bold")[Website], link(site)[#bare(site)],
    text(weight: "bold")[Archived releases], if doi != none { link("https://doi.org/" + doi)[doi.org/#doi] } else { missing("Zenodo DOI") },
  )
]

#head[About the workshop]
Agricultural innovation needs products tested in real conditions, with the diverse users, environments and practices that decide whether they are adopted. This workshop treats product testing with users as a design process, from the problem users report to the experiment that answers it. Teams bring their own cases, test whether the reported problem is the real problem, decide where tricot fits, and leave with a trial design and a data plan. tricot stands for triadic comparison of technology options. An optional track takes analysts and students from trial data to results they can defend, in R or Python. The sessions also run as a master's or PhD course.

#pagebreak()

#head[What the materials hold]
#table(
  columns: (2.4cm, 2cm, 1fr),
  stroke: none,
  inset: (x: 6pt, y: 5pt),
  fill: (_, r) => if r == 0 { dkg } else if calc.odd(r) { ltg } else { white },
  table.header(
    text(fill: white, weight: "bold")[Part],
    text(fill: white, weight: "bold")[Sessions],
    text(fill: white, weight: "bold")[Content],
  ),
  [Understand], [01 to 06], [Participation in crop improvement, the tricot approach, lessons learned, reframing the problem, a tasting exercise],
  [Frame], [07 to 13], [Results and decisions, what tricot can test, defining the trial, exploring the solution space, budgets],
  [Design], [14 to 19], [Trial design on a digital platform, data standards and governance, the on-farm testing commons, an evaluation exercise],
  [Analyse], [20 to 25], [A project-oriented workflow, the Plackett-Luce model, rankings from trial data, options and traits, user groups, R-Instat],
  [Plan], [No slides], [An action plan for each case, who does what, by when and with which support],
)

#v(0.3em)
Each session is a slide deck with speaker notes, in English, French, Spanish, Portuguese and Swahili. The website adds a self-study guide, a facilitation guide, an example agenda, a course description, guides for the working groups, live exercises with scripts, and the credits of every photo.

#head[How to use it]
- *Run a workshop.* Pick the sessions that fit, follow the facilitation guide and adapt the example agenda. No installation is needed.
- *Teach a course.* The course description gives learning outcomes, assessment and literature for credits.
- *Ask an AI assistant.* Paste the repository link into an assistant with web access and ask in your own words. The repository carries instructions for assistants.
- *Adapt it.* The slides are Quarto files. Fork the repository, change what you need and credit the source.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.5cm,
  [
    #head[Licence]
    Text, slides and code are under #link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0]. Photos keep the rights of their authors and are listed with their credits in the repository.
  ],
  [
    #head[Version]
    #if version != none [Version #version] else [#missing("Version")]#if released != none [, released #str(released)]. Later versions are on GitHub and in the Zenodo record.
  ],
)

#head[Funding]
#zen.notes.split(" Photos keep").at(0).trim("Funding: ", at: start)

#head[Part of maniva]
#box(image("/assets/img/maniva/maniva-logo-horizontal.svg", height: 0.9cm))
#v(-0.2em)
The workshop belongs to #link("https://agrdatasci.github.io/maniva/")[maniva], an open commons for agricultural research with a knowledge base, protocols, trial data and analysis workflows.

#head[How to cite]
#card[
  #{
    let short = cff.authors.map(a => {
      let initials = a.at("given-names").split("-").map(g => g.first()).join("-")
      a.at("family-names") + " " + initials
    })
    [#short.join(", ") (#year). #cff.title. Zenodo. ]
    if doi != none { link("https://doi.org/" + doi)[https://doi.org/#doi] } else { missing("DOI") }
  }
]

#v(0.3em)
#text(size: 8pt, fill: gry)[Keywords: #cff.keywords.join(", ")]
