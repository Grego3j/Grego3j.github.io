# Grego3j.github.io

Personal website and CV, built from one set of Typst data files.

```
cv/data/*.typ      <- every CV item lives here, once (edit these)
cv/data.typ        <- loads and normalizes the data (dates, author names, flags)
cv/template.typ    <- CV layout and section functions
cv/cv.typ          <- full CV        -> cv.pdf
cv/cv-short.typ    <- 2-page CV      -> cv-short.pdf
site/template.html <- website layout -> index.html (content filled in by build.py)
build.py           <- builds all three outputs
```

## Updating

1. Edit or add an item in `cv/data/` (a paper in `publications.typ`, a news
   item in `news.typ`, an award in `awards.typ`, ...).
2. Run `python3 build.py` (needs the `typst` CLI) and commit, or just push:
   the GitHub Action rebuilds `cv.pdf`, `cv-short.pdf` and `index.html` and
   commits them. Run `git pull` afterwards to fetch that commit.

`python3 build.py --site` rebuilds only `index.html`.
Do not edit `index.html` by hand; it is overwritten.

## Where an item appears

Every item takes the same three optional flags:

| flag    | controls                      | default       |
| ------- | ----------------------------- | ------------- |
| `cv`    | full CV (`cv.pdf`)            | `true`        |
| `short` | short CV (`cv-short.pdf`)     | same as `cv`  |
| `web`   | website                       | `false`       |

Website sections: About Me (`profile.typ`), Updates (`news.typ`), Selected
Papers (`publications.typ`, `web: true`), Selected Awards (`awards.typ`,
`web: true`), Professional Activities (`service.typ`, `web: true`).

## Text formatting

Bios, news, bullets, and descriptions accept a small markup that renders the
same in the PDF and on the site: `*bold*`, `_italic_`, `[text](url)`, and
`--` for an en dash.

Dates are `"YYYY-MM"`, `"YYYY"`, or `"present"`, given as `start`/`end` or
`date`. Use `when: "..."` for free text such as `"Fall 2020 – Spring 2025"`.
