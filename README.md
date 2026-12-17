# Grego3j.github.io

Personal website and CV, built from one set of Typst data files.

```
cv/data/*.typ      <- every CV item lives here, once (edit these)
cv/data.typ        <- loads and normalizes the data (dates, author names, flags)
cv/template.typ    <- CV layout and section functions
cv/cv.typ          <- full CV        -> cv.pdf
cv/cv-short.typ    <- 2-page CV      -> cv-short.pdf
site/template.html <- website page shell (head, nav, theme)
site/pages/*.html  <- website page bodies -> index.html, publications.html, talks.html, service.html
build.py           <- builds all three outputs
```

## Updating

1. Edit or add an item in `cv/data/` (a paper in `publications.typ`, a news
   item in `news.typ`, an award in `awards.typ`, ...).
2. Run `python3 build.py` (needs the `typst` CLI) and commit, or just push:
   the GitHub Action rebuilds `cv.pdf`, `cv-short.pdf` and `index.html` and
   commits them. Run `git pull` afterwards to fetch that commit.

`python3 build.py --site` rebuilds only `index.html`.
Do not edit the generated `.html` files in the root by hand; they are
overwritten. To add a website page, add a body to `site/pages/`.

## Where an item appears

Every item takes the same three optional flags:

| flag    | controls                      | default       |
| ------- | ----------------------------- | ------------- |
| `cv`    | full CV (`cv.pdf`)            | `true`        |
| `short` | short CV (`cv-short.pdf`)     | same as `cv`  |
| `web`   | website                       | `false`       |

Website sections: About Me (`profile.typ`), Updates (`news.typ`),
Publications (all of `publications.typ`; `featured: true` adds a red bar),
Talks (all of `talks.typ`), Selected Awards (`awards.typ`, `web: true`), and
Service (`service.typ`, `web: true`). Publications and talks are on the site
unless they say `web: false`; everything else only with `web: true`.

## Paper buttons

Each paper on the website gets buttons from its data in `publications.typ`:
`url` (Paper), `arxiv` (arXiv), `doi` (DOI), `code` (Code), any extra `links`,
an Abstract toggle when `abstract` is set, and a Cite toggle with BibTeX that
build.py generates. News items take a `type` (Paper, Talk, Service, Award)
shown as a label.

## Slides, posters, and other files

Put the file in `talks/` (e.g. `talks/2026-prism-poster.pdf`) and add it to
the item's `links` in `cv/data/talks.typ` or `cv/data/publications.typ`:

```typst
links: (
  (label: "Slides", url: "talks/2026-prism-lightning-talk.pdf"),
  (label: "Poster", url: "talks/2026-prism-poster.pdf"),
),
```

It appears as a button on the website and as a small link in the full CV
(which uses the full https:// address, so the PDF's links work anywhere).

## What the home page shows

The home page keeps each section short: it shows items from this year and
last year, plus anything marked `highlight: true` (e.g. GRFP, ICML).
`publications.html` and `talks.html` list everything. The GitHub Action also
rebuilds monthly, so old items drop off the home page on their own.

## Text formatting

Bios, news, bullets, and descriptions accept a small markup that renders the
same in the PDF and on the site: `*bold*`, `_italic_`, `[text](url)`, and
`--` for an en dash.

Dates are `"YYYY-MM"`, `"YYYY"`, or `"present"`, given as `start`/`end` or
`date`. Use `when: "..."` for free text such as `"Fall 2020 – Spring 2025"`.
