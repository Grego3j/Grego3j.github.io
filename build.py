#!/usr/bin/env python3
"""Build the CV PDFs and the website from the Typst data in cv/data/.

    python3 build.py            # cv.pdf, cv-short.pdf, index.html
    python3 build.py --site     # index.html only (no PDF compile)

Requires the `typst` CLI. Uses only the Python standard library.
"""

import html
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
TEMPLATE = ROOT / "site" / "template.html"
OUTPUT = ROOT / "index.html"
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

def header(p: dict) -> str:
    links = "\n".join(
        f"{INDENT}            <a href='{attr(l['url'])}'"
        + (" target='_blank'" if l["url"].endswith(".pdf") else "")
        + f">{esc(l['label'])}</a>"
        for l in p["links"] if l.get("web")
    )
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
    items = "\n".join(f"{INDENT}    <li><b>{esc(n['date-long'])}:</b> {rich(n['text'])}</li>"
                      for n in news)
    return f'{INDENT}<ul class="lead">\n{items}\n{INDENT}</ul>'


TAGS = {"conference": "Conference", "workshop": "Workshop",
        "journal": "Journal", "preprint": "Preprint"}


# Same grouping and order as the CV.
PUB_GROUPS = [
    ("Conference and Workshop Papers", ("conference", "workshop")),
    ("Journal Articles", ("journal",)),
    ("Preprints and Papers Under Review", ("preprint",)),
]


def paper(p: dict) -> str:
    authors = ", ".join(f"<b>{esc(a['full'])}</b>" if a["me"] else esc(a["full"])
                        for a in p["authors"])
    venue = p.get("venue") or p.get("status") or ""
    if p.get("volume"):
        venue += f", {p['volume']}" + (f"({p['issue']})" if p.get("issue") else "")
    link = p.get("web-link")
    link_html = f'\n{INDENT}            <a href="{attr(link)}">Paper</a>' if link else ""
    link_html += link_buttons(p["links"], f"{INDENT}            ")
    cls = ' class="featured"' if p["featured"] else ""
    return f"""{INDENT}    <li{cls}>
{INDENT}        <b>{esc(p['title'])}</b><br>
{INDENT}        {authors}<br>
{INDENT}        <i>{esc(venue)}, {esc(p['year'])}</i><br>
{INDENT}        <div class="links" style="margin-top: 4px;">{link_html}
{INDENT}            <span class="paper-tag {p['type']}">{TAGS[p['type']]}</span>
{INDENT}        </div>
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
        detail = " ".join(rich(b) for b in t.get("bullets", []))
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


# ------------------------------------------------------------------ main ----

def build_site(data: dict) -> None:
    page = TEMPLATE.read_text()
    page = page.replace(
        "<!-- Template for index.html. Edit layout here; content comes from cv/data via build.py. -->",
        "<!-- GENERATED by build.py from site/template.html and cv/data/. Do not edit by hand. -->")
    parts = {
        "NAME": esc(data["profile"]["name"]),
        "HEADER": header(data["profile"]),
        "ABOUT": about(data["profile"]),
        "UPDATES": updates(data["news"]),
        "PAPERS": papers(data["publications"]),
        "TALKS": talks(data["talks"]),
        "AWARDS": awards(data["awards"]),
        "ACTIVITIES": activities(data["service"]),
    }
    for key, value in parts.items():
        marker = f"<!--@{key}@-->"
        if marker not in page:
            sys.exit(f"template is missing {marker}")
        page = page.replace(marker, value)
    OUTPUT.write_text(page)
    print(f"wrote {OUTPUT.name}")


def main() -> None:
    if "--site" not in sys.argv:
        compile_pdfs()
    build_site(load_data())


if __name__ == "__main__":
    main()
