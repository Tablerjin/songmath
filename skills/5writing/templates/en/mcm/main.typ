#set document(title: "[Paper Title]", author: ())

#let serif = ("Palatino", "Times New Roman", "New Computer Modern")
#let sans = ("Helvetica Neue", "Arial", "Helvetica")
#let mono = ("Courier New", "Menlo", "Monaco")
#let ink = rgb("#000000")

#let year = "2026"
#let team-number = "2600000"
#let problem-chosen = "A"
#let paper-title = [Concise Two-Line Paper Title \ Second Line of Paper Title]
#let summary-placeholder = [Summary prose: report methodology and high-level percentage improvements or accuracies across sub-problems; avoid raw parameter lists or p-values. Must fit strictly on Page 1 together with exactly 5 keywords.]
#let keywords = "[Keyword 1]; [Keyword 2]; [Keyword 3]; [Keyword 4]; [Keyword 5]"

// Running header active on EVERY page after Page 1 Summary Sheet (including Contents, Main Body, Memo, References, Appendices, AND Report on Use of AI)
#let page-header = context {
  let curr = counter(page).get().first()
  let matches = query(<end-of-main>)
  let max-main = if matches.len() > 0 {
    counter(page).at(matches.first().location()).first()
  } else {
    counter(page).final().first()
  }
  let right-label = if curr <= max-main {
    [Page #curr of #max-main]
  } else {
    [AI Use Report]
  }
  set par(first-line-indent: 0pt)
  grid(
    columns: (1fr, 1fr),
    align: (left, right),
    text(font: serif, size: 9.5pt, fill: ink)[Team \# #team-number],
    text(font: serif, size: 9.5pt, fill: ink)[#right-label],
  )
  v(0.14em)
  line(length: 100%, stroke: 0.5pt + ink)
}

// Global pure-black academic typography + smart floating figures + indent ALL paragraphs
#set text(font: serif, size: 10.6pt, lang: "en", fill: ink)
#set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.63em, spacing: 0.42em)
#set math.equation(numbering: "(1)")
#set figure(placement: auto, gap: 0.42em)
#set place(clearance: 0.85em)
#show figure.caption: it => [
  #set text(size: 8.8pt, fill: ink)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.52em)
  #it
]
#show heading.where(level: 1): it => block(above: 0.95em, below: 0.38em, sticky: true)[
  #set par(first-line-indent: 0pt)
  #text(font: serif, size: 14.5pt, weight: "bold", fill: ink)[
    #if it.numbering != none { counter(heading).display("1") + h(0.75em) }#it.body
  ]
]
#show heading.where(level: 2): it => block(above: 0.72em, below: 0.28em, sticky: true)[
  #set par(first-line-indent: 0pt)
  #text(font: serif, size: 11.8pt, weight: "bold", fill: ink)[
    #if it.numbering != none { counter(heading).display("1.1") + h(0.65em) }#it.body
  ]
]
#show heading.where(level: 3): it => block(above: 0.55em, below: 0.22em, sticky: true)[
  #set par(first-line-indent: 0pt)
  #text(font: serif, size: 10.6pt, weight: "bold", fill: ink)[
    #if it.numbering != none { counter(heading).display("1.1.1") + h(0.55em) }#it.body
  ]
]

// ---- Page 1: One-Page Summary Sheet (No Running Header) ----
#page(
  paper: "a4",
  margin: (top: 0.9in, bottom: 0.9in, left: 0.95in, right: 0.95in),
  header: none,
  footer: none,
)[
  #v(-1.4em)
  #{
    set par(first-line-indent: 0pt, leading: 0.45em, spacing: 0pt)
    grid(
      columns: (0.31fr, 0.38fr, 0.31fr),
      align: (center + top, center + top, center + top),
      [
        #text(size: 11pt, weight: "bold")[Problem Chosen]
        #v(1.0em)
        #text(size: 22pt)[#problem-chosen]
      ],
      [
        #text(size: 11pt, weight: "bold")[#year] \
        #text(size: 11pt, weight: "bold")[MCM/ICM] \
        #text(size: 11pt, weight: "bold")[Summary Sheet]
      ],
      [
        #text(size: 11pt, weight: "bold")[Team Control Number]
        #v(1.0em)
        #text(size: 22pt)[#team-number]
      ],
    )
  }
  #v(0.5em)
  #line(length: 100%, stroke: 0.9pt + ink)
  #v(1.25em)
  #align(center)[
    #set par(first-line-indent: 0pt, leading: 0.78em)
    #text(size: 15.5pt, weight: "bold")[#paper-title]
  ]
  #v(1.35em)
  #align(center)[#text(size: 12.5pt, weight: "bold")[Summary]]
  #v(1.05em)
  #{
    set text(size: 9.8pt)
    set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.61em, spacing: 0.45em)
    summary-placeholder
  }
  #v(0.75em)
  #{
    set par(first-line-indent: 0pt)
    text(size: 9.8pt)[*Keywords:* #keywords]
  }
]

// ---- Page 2 Onward: Unified Running Header Through Very Last Page (Including AI Use Report) ----
#set page(
  paper: "a4",
  margin: (top: 0.95in, bottom: 0.95in, left: 0.95in, right: 0.95in),
  header: page-header,
  footer: none,
)
#counter(page).update(2)

// ---- Page 2: Centered Dynamic Table of Contents ----
#v(0.3em)
#align(center)[#text(size: 20pt, weight: "bold", fill: ink)[Contents]]
#v(1.6em)
#block[
  #set par(first-line-indent: 0pt, leading: 0.85em)
  #set outline.entry(fill: repeat([ . ]))
  #show outline.entry.where(level: 1): it => {
    v(1.30em, weak: true)
    strong(text(size: 12pt, fill: ink, it))
  }
  #show outline.entry.where(level: 2): it => {
    v(0.74em, weak: true)
    text(size: 11pt, fill: ink, it)
  }
  #outline(title: none, depth: 2, indent: 1.8em)
]

#pagebreak()
#set heading(numbering: "1.1")

#include "sections/1_introduction.typ"
#include "sections/2_assumptions.typ"
#include "sections/3_model_design.typ"
#include "sections/4_solution.typ"
#include "sections/5_sensitivity.typ"
#include "sections/6_strengths_weaknesses.typ"
#include "sections/7_conclusions.typ"

// ---- References ----
#pagebreak()
#heading(level: 1, numbering: none, outlined: true)[References]
#v(1.2em)
#include "references.typ"

// ---- Optional Appendix (Excluded from Contents) ----
#pagebreak()
#heading(level: 1, numbering: none, outlined: false)[Appendix A #h(1.0em) Core Code]
#include "sections/A_code.typ"

// Exact boundary of the <= 25-page counted MCM submission
#metadata("end-of-main") <end-of-main>

// ---- Report on Use of AI (Excluded from 25-Page Limit & Contents; Retains Running Page Header!) ----
#pagebreak()
#heading(level: 1, numbering: none, outlined: false)[Report on Use of AI]
#v(0.5em)
#{
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.55em)
  [In accordance with the COMAP AI Use Policy, we document our transparent use of generative AI tools during the preparation of this solution. This report does not count toward the 25-page solution limit.]

  v(0.4em)
  [*1. AI Tools Utilized*]
  list(
    [*Tool:* [Model / Assistant Name]],
    [*Scope:* [Coding, mathematical cross-checking, and language polishing]],
  )

  v(0.4em)
  [*2. Summary of Usage and Verification*]
  list(
    [*Problem Analysis and Modeling:* [Describe assistance and independent mathematical verification.]],
    [*Computation and Visualization:* [Describe code verification and deterministic reproducibility.]],
    [*Drafting and Proofreading:* [Confirm all citations and numerical findings were independently verified.]],
  )
}
