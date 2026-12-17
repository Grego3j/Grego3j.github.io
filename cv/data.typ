// Single entry point for all CV data. Both the Typst CV and the website
// generator (build.py) read `data` from here, so derived fields such as
// formatted dates and author names are computed once, in one place.
//
//   typst eval 'import "/cv/data.typ": data; data' --root .

#import "data/profile.typ": profile
#import "data/news.typ": news
#import "data/education.typ": education
#import "data/experience.typ": experience
#import "data/publications.typ": publications
#import "data/awards.typ": awards
#import "data/talks.typ": talks, talks-summary
#import "data/service.typ": service
#import "data/activities.typ": activities
#import "data/skills.typ": skills

// ---------------------------------------------------------------- dates ----

#let _months-short = ("Jan.", "Feb.", "Mar.", "Apr.", "May", "June", "July", "Aug.", "Sept.", "Oct.", "Nov.", "Dec.")
#let _months-long = ("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December")

// "2026-03" -> "Mar. 2026" (or "March 2026" when long); "2026" -> "2026".
#let fmt-date(d, long: false) = {
  if d == none { return none }
  let d = str(d)
  if lower(d) == "present" { return "Present" }
  let parts = d.split("-")
  if parts.len() < 2 { return d }
  let names = if long { _months-long } else { _months-short }
  names.at(int(parts.at(1)) - 1) + " " + parts.at(0)
}

// Display string for an item: `when` if given, else start -- end, else date.
#let fmt-dates(it) = {
  if "when" in it { return it.when }
  let start = it.at("start", default: it.at("date", default: none))
  if start == none { return none }
  let end = it.at("end", default: none)
  if end == none { fmt-date(start) } else { fmt-date(start) + " – " + fmt-date(end) }
}

#let _year(it) = {
  let d = it.at("start", default: it.at("date", default: it.at("when", default: "")))
  let m = str(d).match(regex("\d{4}"))
  if m == none { none } else { m.text }
}

// ------------------------------------------------------------ visibility ----

#let _flags(it) = {
  let cv = it.at("cv", default: true)
  (
    cv: cv,
    short: it.at("short", default: cv),
    web: it.at("web", default: false),
    // Keep on the website's home page even once it is more than 2 years old.
    highlight: it.at("highlight", default: false),
  )
}

// Extra links (slides, posters, code, ...). A relative url such as
// "talks/poster.pdf" is a file in this repo: the website links it as is, and
// the PDF CVs get the full address on your website (`abs-url`).
#let _abs(url) = if url.starts-with("http") or url.starts-with("mailto:") { url } else {
  profile.website.trim("/", at: end) + "/" + url.trim("/", at: start)
}
#let _links(it) = it.at("links", default: ()).map(l => l + (abs-url: _abs(l.url)))

#let _norm(it) = it + _flags(it) + (dates: fmt-dates(it), year: _year(it), links: _links(it))

// --------------------------------------------------------------- authors ----

// "Noirot Ferrand, Jean-Charles" -> "Noirot Ferrand, J.-C."
#let _initial(part) = if part.ends-with(".") { part } else { part.first() + "." }
#let _initials(given) = {
  let tokens = given.split(" ").filter(t => t != "")
  tokens.map(t => t.split("-").map(_initial).join("-")).join(" ")
}

#let _author(a) = {
  let (family, given) = a.split(",").map(s => s.trim())
  (
    family: family,
    given: given,
    full: given + " " + family,
    apa: family + ", " + _initials(given),
    me: a == profile.author-key,
  )
}

#let _pub(p) = {
  let arxiv-url = if "arxiv" in p { "https://arxiv.org/abs/" + p.arxiv } else { none }
  let doi-url = if "doi" in p { "https://doi.org/" + p.doi } else { none }
  // CV link: DOI, else the paper's own url, else arXiv.
  let link = if doi-url != none { doi-url } else { p.at("url", default: arxiv-url) }
  let web-link = p.at("url", default: link)
  let n = _norm((web: true, featured: false) + p)
  let code = if "code" in p { ((label: "Code", url: p.code, abs-url: p.code),) } else { () }
  // Publications and talks are on the website unless they say `web: false`.
  n + (
    arxiv-url: arxiv-url,
    doi-url: doi-url,
    links: code + n.links,
    authors: p.authors.map(_author),
    link: link,
    web-link: web-link,
    venue: p.at("venue", default: none),
    year: str(p.year),
  )
}

// ---------------------------------------------------------------- export ----

// "a, b, and c"
#let _sentence(items) = if items.len() <= 2 { items.join(" and ") } else {
  items.slice(0, -1).join(", ") + ", and " + items.last()
}

#let data = (
  profile: profile + (
    interests-sentence: _sentence(
      // Lowercase "Computer vision" -> "computer vision", but keep "AI security".
      profile.interests.enumerate().map(((i, s)) => {
        if i > 0 and s.match(regex("^[A-Z][a-z]")) != none { lower(s.first()) + s.slice(1) } else { s }
      })
    ) + ".",
  ),
  news: news.map(n => _norm(n) + (date-long: fmt-date(n.date, long: true))),
  education: education.map(_norm),
  experience: experience.map(_norm),
  publications: publications.map(_pub),
  awards: awards.map(_norm),
  talks: talks.map(t => _norm((web: true) + t)),
  talks-summary: talks-summary,
  service: service.map(_norm),
  activities: activities.map(_norm),
  skills: skills,
)
