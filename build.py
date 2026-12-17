#!/usr/bin/env python3
"""Build the CV PDFs and the website from the Typst data in cv/data/.

    python3 build.py            # cv.pdf, cv-short.pdf, and the website pages
    python3 build.py --site     # website pages only (no PDF compile)

Each file in site/pages/ becomes a page of the same name, wrapped in
site/template.html. The home page shows only recent items (this year and
last year) plus anything marked `highlight: true`; publications.html and
talks.html list everything.

Requires the `typst` CLI. Uses only the Python standard library.
"""

import html
import json
import re
import subprocess
import sys
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parent
TEMPLATE = ROOT / "site" / "template.html"
PAGES = ROOT / "site" / "pages"

# Home page window: items from this calendar year and the previous one.
RECENT_YEARS = 2
PDFS = {"cv/cv.typ": "cv.pdf", "cv/cv-short.typ": "cv-short.pdf"}

INDENT = " " * 20


# ------------------------------------------------------------------ data ----

def typst(*args: str) -> str:
    result = subprocess.run(["typst", *args, "--root", str(ROOT)], cwd=ROOT,
                            capture_output=True, text=True)
    if result.returncode != 0:
        sys.exit(result.stderr)
    return result.stdout


def load_data() -> dict:
    return json.loads(typst("eval", 'import "/cv/data.typ": data; data'))


def compile_pdfs() -> None:
    for src, out in PDFS.items():
        typst("compile", src, out)
        print(f"wrote {out}")


# ------------------------------------------------------------- rich text ----
# Mirrors cv/rich.typ:  *bold*  _italic_  [text](url)  --  (en dash)

LINK = re.compile(r"\[([^\]]+)\]\(([^)]+)\)")


def _inline(text: str) -> str:
    text = html.escape(text, quote=False)
    text = text.replace("---", "—").replace("--", "–")
    text = re.sub(r"\*([^*]+)\*", r"<b>\1</b>", text)
    text = re.sub(r"(?<![\w/])_([^_]+)_(?!\w)", r"<i>\1</i>", text)
    return text


def rich(text: str) -> str:
    out, last = [], 0
    for m in LINK.finditer(text):
        out.append(_inline(text[last:m.start()]))
        out.append(f'<a href="{html.escape(m.group(2))}">{_inline(m.group(1))}</a>')
        last = m.end()
    out.append(_inline(text[last:]))
    return "".join(out)


def esc(text: str) -> str:
    return html.escape(text, quote=False)


def attr(text: str) -> str:
    return html.escape(text, quote=True)


# -------------------------------------------------------------- sections ----

def on_home(item: dict) -> bool:
    """Recent (within RECENT_YEARS calendar years) or marked `highlight`."""
    year = item.get("year")
    recent = year is not None and int(year) > date.today().year - RECENT_YEARS
    return recent or item.get("highlight", False)


def header(p: dict) -> str:
    def profile_link(l: dict) -> str:
        if l.get("email"):
            # Assembled by the page's JavaScript so the address isn't in the HTML.
            user, domain = p["email"].split("@")
            return (f"{INDENT}            <a href='#' class='js-email' "
                    f"data-u='{attr(user[::-1])}' data-d='{attr(domain[::-1])}'>{esc(l['label'])}</a>")
        target = " target='_blank'" if l["url"].endswith(".pdf") else ""
        return f"{INDENT}            <a href='{attr(l['url'])}'{target}>{esc(l['label'])}</a>"

    links = "\n".join(profile_link(l) for l in p["links"] if l.get("web"))
    lines = "<br>\n".join(f"{INDENT}            {esc(x)}" for x in p["headline"])
    return f"""{INDENT}<div class="row align-items-center" style="margin-bottom: 16px;">
{INDENT}    <div class="col-auto">
{INDENT}        <img src="images/portrait.jpeg" alt="{attr(p['name'])}" class="profile">
{INDENT}    </div>
{INDENT}    <div class="col">
{INDENT}        <h3 class="title" style="margin-bottom: 4px;">{esc(p['name'])}</h3>
{INDENT}        <h3 class="ttitle">
{lines}</h3>
{INDENT}        <div class="links" style="margin-top: 8px;">
{links}
{INDENT}        </div>
{INDENT}    </div>
{INDENT}</div>"""


def about(p: dict) -> str:
    paras = "\n".join(f"{INDENT}<p class=\"lead\">{rich(b)}</p>" for b in p["bio"])
    interests = "\n".join(f"{INDENT}    <li>{rich(i)}</li>" for i in p["interests"])
    return f"""{INDENT}<h3 class="subtitle">About Me</h3>
{paras}
{INDENT}<ul class="lead">
{interests}
{INDENT}</ul>
{INDENT}<p class="lead">{rich(p['bio-closing'])}</p>"""


def updates(news: list) -> str:
    def tag(n: dict) -> str:
        t = n.get("type")
        return f'<span class="news-tag {t.lower()}">{esc(t)}</span> ' if t else ""
    def li(n: dict) -> str:
        return f"{INDENT}    <li>{tag(n)}<b>{esc(n['date-long'])}:</b> {rich(n['text'])}</li>"
    # `highlight: true` items stay pinned at the top; the rest scroll in a
    # fixed-height box so the list never takes over the page.
    pinned = [n for n in news if n.get("highlight")]
    rest = [n for n in news if not n.get("highlight")]
    out = []
    if pinned:
        out.append(f'{INDENT}<ul class="lead news-pinned">\n' + "\n".join(map(li, pinned)) + f"\n{INDENT}</ul>")
    if rest:
        out.append(f'{INDENT}<div class="news-scroll" tabindex="0" aria-label="More updates">\n'
                   f'{INDENT}<ul class="lead">\n' + "\n".join(map(li, rest)) + f"\n{INDENT}</ul>\n{INDENT}</div>")
    return "\n".join(out)


TAGS = {"conference": "Conference", "workshop": "Workshop",
        "journal": "Journal", "preprint": "Preprint"}


# Same grouping and order as the CV.
PUB_GROUPS = [
    ("Conference and Workshop Papers", ("conference", "workshop")),
    ("Journal Articles", ("journal",)),
    ("Preprints and Papers Under Review", ("preprint",)),
]


def bibtex(p: dict) -> str:
    """BibTeX entry generated from the publication data."""
    first = p["authors"][0]["family"].split()[-1].lower()
    word = next((w for w in re.findall(r"[A-Za-z]+", p["title"])
                 if w.lower() not in {"a", "an", "the", "of", "on", "for", "in"}), "paper")
    key = f"{first}{p['year']}{word.lower()}"
    kind = {"conference": "inproceedings", "workshop": "inproceedings",
            "journal": "article", "preprint": "misc"}[p["type"]]
    fields = [("title", "{" + p["title"] + "}"),
              ("author", " and ".join(f"{a['family']}, {a['given']}" for a in p["authors"]))]
    if kind == "inproceedings" and p.get("venue"):
        fields.append(("booktitle", p["venue"]))
    if kind == "article":
        fields.append(("journal", p["venue"]))
    for f in ("volume", "pages", "publisher", "month"):
        if p.get(f):
            fields.append((f, p[f].replace("–", "--")))
    if p.get("issue"):
        fields.append(("number", p["issue"]))
    fields.append(("year", p["year"]))
    if p.get("doi"):
        fields.append(("doi", p["doi"]))
    if p.get("arxiv"):
        fields += [("eprint", p["arxiv"]), ("archivePrefix", "arXiv")]
    if p.get("status"):
        fields.append(("note", p["status"]))
    if p.get("url") and not p.get("doi"):
        fields.append(("url", p["url"]))
    body = ",\n".join(f"  {k} = {{{v}}}" for k, v in fields)
    return f"@{kind}{{{key},\n{body}\n}}"


def paper(p: dict) -> str:
    authors = ", ".join(f"<b>{esc(a['full'])}</b>" if a["me"] else esc(a["full"])
                        for a in p["authors"])
    venue = p.get("venue") or p.get("status") or ""
    if p.get("volume"):
        venue += f", {p['volume']}" + (f"({p['issue']})" if p.get("issue") else "")
    i = f"{INDENT}            "
    buttons = []
    if p.get("url") and p["url"] != p.get("arxiv-url"):
        buttons.append(("Paper", p["url"]))
    if p.get("arxiv-url"):
        buttons.append(("arXiv", p["arxiv-url"]))
    if p.get("doi-url"):
        buttons.append(("DOI", p["doi-url"]))
    link_html = "".join(f'\n{i}<a href="{attr(u)}">{l}</a>' for l, u in buttons)
    link_html += link_buttons(p["links"], i)
    # Abstract / Cite toggles; ids are unique per page.
    uid = re.sub(r"\W", "", bibtex(p).split("{", 1)[1].split(",", 1)[0])
    panels = ""
    if p.get("abstract"):
        link_html += f'\n{i}<button type="button" class="toggle" data-target="abs-{uid}">Abstract</button>'
        panels += f'\n{INDENT}        <div class="panel" id="abs-{uid}" hidden><p>{esc(p["abstract"])}</p></div>'
    link_html += f'\n{i}<button type="button" class="toggle" data-target="bib-{uid}">Cite</button>'
    panels += f'\n{INDENT}        <div class="panel" id="bib-{uid}" hidden><pre>{esc(bibtex(p))}</pre></div>'
    cls = ' class="featured"' if p["featured"] else ""
    return f"""{INDENT}    <li{cls}>
{INDENT}        <b>{esc(p['title'])}</b><br>
{INDENT}        {authors}<br>
{INDENT}        <span class="paper-tag {p['type']}">{TAGS[p['type']]}</span><i>{esc(venue)}, {esc(p['year'])}</i><br>
{INDENT}        <div class="links" style="margin-top: 4px;">{link_html}
{INDENT}        </div>{panels}
{INDENT}    </li>"""


def papers(pubs: list) -> str:
    pubs = [p for p in pubs if p["web"]]
    out = []
    if any(p["featured"] for p in pubs):
        out.append(f'{INDENT}<p class="lead pub-note">Papers marked with a red bar are '
                   f'part of my current research.</p>')
    for title, types in PUB_GROUPS:
        group = [p for p in pubs if p["type"] in types]
        if not group:
            continue
        out.append(f'{INDENT}<p class="lead pub-group">{esc(title)}</p>')
        out.append(f'{INDENT}<ul class="lead pub-list">')
        out += [paper(p) for p in group]
        out.append(f"{INDENT}</ul>")
    return "\n".join(out)


def link_buttons(links: list, indent: str) -> str:
    """Pill buttons (same style as "Paper") for an item's slides, posters, etc."""
    return "".join(
        f'\n{indent}<a href="{attr(l["url"])}"'
        + (' target="_blank"' if l["url"].lower().endswith(".pdf") else "")
        + f'>{esc(l["label"])}</a>'
        for l in links)


def talks(items: list) -> str:
    lis = []
    for t in (t for t in items if t["web"]):
        detail = (f'{esc(t.get("format", "Talk"))}: &ldquo;{esc(t["work"])}&rdquo;'
                  if t.get("work") else "")
        detail_html = f'<br>\n{INDENT}        <span class="talk-detail">{detail}</span>' if detail else ""
        buttons = link_buttons(t["links"], f"{INDENT}            ")
        buttons_html = (f'\n{INDENT}        <div class="links" style="margin-top: 4px;">{buttons}'
                        f'\n{INDENT}        </div>') if buttons else ""
        lis.append(f"{INDENT}    <li style=\"margin-bottom: 8px;\"><b>{esc(t['title'])},</b> {esc(t['location'])}, "
                   f"{esc(t['dates'])}{detail_html}{buttons_html}</li>")
    body = "\n".join(lis)
    return f'{INDENT}<ul class="lead">\n{body}\n{INDENT}</ul>'


def awards(items: list) -> str:
    lis = "\n".join(
        f"{INDENT}    <li><b>{esc(a['title'])}, {esc(a['org'])},</b> {esc(a['year'] or a['dates'])}</li>"
        for a in items if a["web"])
    return f'{INDENT}<ul class="lead">\n{lis}\n{INDENT}</ul>'


def activities(items: list) -> str:
    items = [i for i in items if i["web"]]
    groups = list(dict.fromkeys(i["group"] for i in items))
    out = []
    for g in groups:
        out.append(f'{INDENT}<p class="lead"><b>{esc(g)}</b></p>')
        out.append(f'{INDENT}<ul class="lead">')
        for i in (i for i in items if i["group"] == g):
            when = esc(i["dates"])
            if i.get("url"):
                when = f'<a href="{attr(i["url"])}">{when}</a>'
            out.append(f"{INDENT}    <li><b>{esc(i['title'])},</b> {when}</li>")
            if i.get("links"):
                out.append(f'{INDENT}    <ul class="lead">')
                out += [f'{INDENT}        <li><a href="{attr(l["url"])}">{esc(l["label"])}</a></li>'
                        for l in i["links"]]
                out.append(f"{INDENT}    </ul>")
        out.append(f"{INDENT}</ul>")
    return "\n".join(out)


HOME_SERVICE_COUNT = 5


def service_home(items: list) -> str:
    """Home page service: `highlight: true` items, then the 5 most recent others."""
    items = [i for i in items if i["web"]]

    def li(i: dict) -> str:
        title = esc(i["title"])
        if i.get("url"):
            title = f'<a href="{attr(i["url"])}">{title}</a>'
        return (f'{INDENT}    <li><span class="svc-role">{esc(i["group"])}</span>'
                f'<b>{title},</b> {esc(i["dates"])}</li>')

    highlights = [i for i in items if i.get("highlight")]
    # Newest first by year; items from the same year keep their data order.
    recent = sorted((i for i in items if not i.get("highlight")),
                    key=lambda i: -int(i["year"] or 0))[:HOME_SERVICE_COUNT]
    out = []
    if highlights:
        out.append(f'{INDENT}<ul class="lead service-highlights">\n'
                   + "\n".join(map(li, highlights)) + f"\n{INDENT}</ul>")
    out.append(f'{INDENT}<ul class="lead service-recent">\n'
               + "\n".join(map(li, recent)) + f"\n{INDENT}</ul>")
    return "\n".join(out)


def teaching(items: list) -> str:
    lis = []
    for t in (t for t in items if t.get("kind") == "teaching" and t["cv"]):
        bullets = [b if isinstance(b, str) else b["text"] for b in t.get("bullets", [])]
        detail = " ".join(rich(b) for b in bullets)
        lis.append(f"{INDENT}    <li style=\"margin-bottom: 8px;\"><b>{esc(t['title'])}, {esc(t['org'])},</b> "
                   f"{esc(t['dates'])}<br>\n{INDENT}        <span class=\"talk-detail\">{detail}</span></li>")
    return f'{INDENT}<ul class="lead">\n' + "\n".join(lis) + f"\n{INDENT}</ul>"


# ------------------------------------------------------------------ main ----

def fill(text: str, parts: dict) -> str:
    for key, value in parts.items():
        text = text.replace(f"<!--@{key}@-->", value)
    left = re.findall(r"<!--@(\w+)@-->", text)
    if left:
        sys.exit(f"no content for markers: {', '.join(left)}")
    return text


def build_site(data: dict) -> None:
    shell = TEMPLATE.read_text().replace(
        "<!-- Page shell shared by every page. Page bodies are in site/pages/; content comes from cv/data via build.py. -->",
        "<!-- GENERATED by build.py from site/ and cv/data/. Do not edit by hand. -->")
    name = esc(data["profile"]["name"])
    pubs = [p for p in data["publications"] if p["web"]]
    talk_list = [t for t in data["talks"] if t["web"]]
    home = lambda items: [i for i in items if on_home(i)]
    parts = {
        "NAME": name,
        "HEADER": header(data["profile"]),
        "ABOUT": about(data["profile"]),
        "UPDATES": updates(home(data["news"])),
        "PAPERS": papers(home(pubs)),
        "PAPERS_ALL": papers(pubs),
        "PAPERS_COUNT": str(len(pubs)),
        "TALKS": talks(home(talk_list)),
        "TALKS_ALL": talks(talk_list),
        "TALKS_COUNT": str(len(talk_list)),
        "AWARDS": awards(home(data["awards"])),
        "ACTIVITIES": service_home(data["service"]),
        "ACTIVITIES_ALL": activities(data["service"]),
        "TEACHING": teaching(data["experience"]),
    }
    for src in sorted(PAGES.glob("*.html")):
        body = src.read_text()
        if body.startswith("<!--"):  # drop the fragment's own header comment
            body = body.split("-->", 1)[1].lstrip("\n")
        is_home = src.name == "index.html"
        title = name if is_home else f"{src.stem.capitalize()} | {name}"
        page = fill(shell, {**parts, "TITLE": title, "HOME": "" if is_home else "./",
                            "BODY": fill(body, parts)})
        (ROOT / src.name).write_text(page)
        print(f"wrote {src.name}")


def main() -> None:
    if "--site" not in sys.argv:
        compile_pdfs()
    build_site(load_data())


if __name__ == "__main__":
    main()
