// Layout for the CV. Section functions take normalized items from data.typ;
// `variant` ("full" or "short") picks which items appear, and `compact`
// switches a section to its one-line-per-item layout.

#import "rich.typ": rich

#let accent = rgb("#8a1c1c")
#let muted = luma(85)

// Items visible in a variant ("full" -> `cv` flag, "short" -> `short` flag).
#let pick(items, variant) = items.filter(it => if variant == "short" { it.short } else { it.cv })

#let _link(url, body) = link(url, text(fill: accent, body))

// Small accent-coloured "Slides · Poster" links for an item's `links`.
#let extra-links(links) = if links.len() > 0 {
  text(8.5pt, links.map(l => _link(l.abs-url, l.label)).join(text(fill: muted, " · ")))
}

// ------------------------------------------------------------- document ----

#let cv-doc(profile, body) = {
  set document(title: profile.name + " -- Curriculum Vitae", author: profile.name)
  set page(
    paper: "us-letter",
    margin: (x: 0.7in, top: 0.6in, bottom: 0.65in),
    footer: context {
      set text(8pt, fill: luma(120))
      profile.name
      h(1fr)
      [Updated #datetime.today().display("[month repr:long] [year]")]
      h(1fr)
      counter(page).display("1 / 1", both: true)
    },
  )
  set text(font: ("Libertinus Serif", "Times New Roman"), size: 10.5pt, hyphenate: false)
  set par(leading: 0.48em, spacing: 0.6em)
  set list(indent: 0.55em, body-indent: 0.45em, spacing: 0.4em,
           marker: text(fill: accent, size: 0.8em, baseline: -0.05em, sym.bullet))
  set enum(spacing: 0.5em, indent: 0em, body-indent: 0.6em)

  // Header: name, then a contact line.
  let parts = (profile.location,)
  parts += profile.links.filter(l => l.at("cv", default: false)).map(l => _link(l.url, l.display))
  align(center, stack(
    spacing: 0.55em,
    text(22pt, weight: "bold", tracking: 0.04em, upper(profile.name)),
    text(10pt, parts.join(text(fill: accent, "  |  "))),
  ))
  v(0.2em)
  body
}

// -------------------------------------------------------------- building blocks ----

#let section(title, body) = {
  block(above: 1.05em, below: 0.5em, sticky: true, width: 100%, stack(
    spacing: 0.28em,
    text(10.5pt, weight: "bold", fill: accent, tracking: 0.08em, upper(title)),
    line(length: 100%, stroke: 0.7pt + accent),
  ))
  body
}

#let subsection(title) = block(above: 0.7em, below: 0.4em, sticky: true,
  text(style: "italic", fill: muted, title))

// One CV entry: bold heading with date on the right, an optional italic
// line, then bullets.
#let entry(head, date: none, sub: none, sub-right: none, bullets: (), above: 0.75em) = block(
  above: above, below: 0pt, width: 100%, breakable: true, {
    // Sticky: never leave a heading stranded at the bottom of a page.
    block(sticky: true, below: 0pt, grid(
      columns: (1fr, auto), column-gutter: 1.2em, row-gutter: 0.42em,
      head, align(right, if date != none { date }),
      ..if sub != none or sub-right != none {
        (if sub != none { emph(sub) }, align(right, if sub-right != none { sub-right }))
      },
    ))
    if bullets.len() > 0 {
      v(0.4em, weak: true)
      list(..bullets.map(b => rich(b)))
    }
  },
)

// A single line: left text, right-aligned date.
#let line-item(lhs, rhs, above: 0.42em) = block(above: above, below: 0pt,
  grid(columns: (1fr, auto), column-gutter: 1.2em, lhs, align(right, if rhs != none { rhs })))

#let _heading(it) = {
  let parts = (strong(it.title),)
  if "org" in it { parts.push(strong(it.org)) }
  parts.join(strong(", "))
}

// ------------------------------------------------------------- sections ----

#let section-education(items, variant: "full") = section("Education", {
  for e in pick(items, variant) {
    entry(strong(e.institution + ", " + e.location), date: e.dates)
    block(above: 0.4em, below: 0pt, pad(left: 1em, {
      for d in e.degrees {
        let name = d.name + if "note" in d { " (" + d.note + ")" } else { "" }
        line-item(name, if "gpa" in d [GPA: #d.gpa], above: 0.32em)
      }
      if "details" in e {
        block(above: 0.32em, text(fill: muted, e.details.join("  |  ")))
      }
    }))
  }
})

#let section-paragraph(title, body) = section(title, rich(body))

#let section-entries(title, items, variant: "full", compact: false) = {
  let items = pick(items, variant)
  if items.len() == 0 { return }
  section(title, {
    for it in items {
      if compact {
        let note = if "note" in it [ (#it.note)] else []
        line-item(_heading(it) + note, it.dates, above: 0.45em)
      } else {
        // Bullets may be strings or (text:, cv:, short:) dicts.
        let bullets = it.at("bullets", default: ()).filter(b => {
          if type(b) == str { return true }
          let cv = b.at("cv", default: true)
          if variant == "short" { b.at("short", default: cv) } else { cv }
        }).map(b => if type(b) == str { b } else { b.text })
        entry(_heading(it), date: it.dates, sub: it.at("role", default: none), bullets: bullets)
      }
    }
  })
}

// ---- publications ----

#let _authors(authors) = {
  let names = authors.map(a => if a.me { strong(a.apa) } else { a.apa })
  if names.len() == 1 { names.first() }
  else { names.slice(0, -1).join(", ") + ", & " + names.last() }
}

#let citation(p, compact: false) = {
  let venue = if compact { p.at("short-venue", default: p.venue) } else { p.venue }
  let date = p.year + if "month" in p and not compact { ", " + p.month } else { "" }
  [#_authors(p.authors) (#date). #p.title. ]
  if venue != none { emph(venue) }
  if "volume" in p [, #emph(p.volume)]
  if "issue" in p [(#p.issue)]
  if "pages" in p and not (compact and p.type != "journal") [, #p.pages]
  if "publisher" in p and not compact [. #p.publisher]
  if "status" in p [#emph(p.status)]
  [.]
  if p.link != none and not compact {
    h(0.4em)
    _link(p.link, text(8.5pt, if "doi" in p [DOI] else if p.link == p.arxiv-url [arXiv] else [Link]))
  }
  if p.links.len() > 0 and not compact {
    text(fill: muted, 8.5pt, " · ")
    extra-links(p.links)
  }
}

#let section-publications(items, variant: "full", compact: false) = {
  let items = pick(items, variant)
  let groups = (
    ("Conference and Workshop Papers", ("conference", "workshop")),
    ("Journal Articles", ("journal",)),
    ("Preprints and Papers Under Review", ("preprint",)),
  )
  section("Publications", {
    let n = 1
    for (title, types) in groups {
      let ps = items.filter(p => p.type in types)
      if ps.len() == 0 { continue }
      subsection(title)
      enum(start: n, ..ps.map(p => citation(p, compact: compact)))
      n += ps.len()
    }
  })
}

// ---- awards ----

#let section-awards(title, items, variant: "full", compact: false) = {
  let items = pick(items, variant)
  section(title, {
    for a in items {
      let note = if "note" in a [ (#a.note)] else []
      if compact {
        let org = a.at("short-org", default: a.org)
        line-item([*#a.title*#note, #org], a.dates, above: 0.4em)
      } else {
        block(above: 0.6em, below: 0pt, breakable: false, {
          line-item([*#a.title*#note], a.dates, above: 0pt)
          block(above: 0.3em, below: 0pt, pad(left: 1em, {
            text(fill: muted, a.org)
            if "description" in a { [ --- ] + text(fill: muted, rich(a.description)) }
          }))
        })
      }
    }
  })
}

// ---- talks ----

#let section-talks(items, summary: none, variant: "full", compact: false) = section(
  "Conference Presentations",
  if compact { list(rich(summary)) } else {
    for t in pick(items, variant) {
      entry(strong(t.title), date: t.dates, sub: t.location, sub-right: extra-links(t.links))
      if "work" in t {
        block(above: 0.35em, below: 0pt, pad(left: 1em,
          [#t.at("format", default: "Talk"): "#t.work"]))
      }
    }
  },
)

// ---- service ----

#let section-service(items, variant: "full") = {
  let items = pick(items, variant)
  if items.len() == 0 { return }
  let groups = ()
  for it in items { if it.group not in groups { groups.push(it.group) } }
  section("Professional Service", {
    for g in groups {
      subsection(g)
      for it in items.filter(i => i.group == g) {
        let title = if "url" in it { link(it.url, it.title) } else { it.title }
        line-item(pad(left: 1em, title), it.dates, above: 0.35em)
      }
    }
  })
}

// ---- skills ----

#let section-skills(groups) = section("Technical Skills", grid(
  columns: (auto, 1fr), column-gutter: 1em, row-gutter: 0.5em,
  ..groups.map(g => (strong(g.label), g.items.join(", "))).flatten(),
))
