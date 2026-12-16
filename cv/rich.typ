// Render the shared mini-markup used in data strings:
//   *bold*   _italic_   [text](url)   -- (en dash)
// Everything else is escaped so plain text never triggers Typst syntax.
// site/build.py implements the same rules for HTML.

#let _special = regex("[\\\\#$@<>~`\\[\\]/=+]")
#let _link = regex("\\[([^\\]]+)\\]\\(([^)]+)\\)")

#let _esc(s) = s.replace(_special, m => "\\" + m.text)

#let rich(s, link-color: none) = {
  if s == none { return none }
  if type(s) == content { return s }
  let out = ""
  let last = 0
  for m in s.matches(_link) {
    out += _esc(s.slice(last, m.start))
    let (txt, url) = m.captures
    let url = url.replace("\\", "\\\\").replace("\"", "\\\"")
    out += "#link(\"" + url + "\")[" + _esc(txt) + "]"
    last = m.end
  }
  out += _esc(s.slice(last))
  eval(out, mode: "markup")
}
