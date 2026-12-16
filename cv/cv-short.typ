// Two-page CV for applications -> cv-short.pdf
// Uses the same data as cv.typ; items with `short: false` are left out.

#import "template.typ": *
#import "data.typ": data

#show: cv-doc.with(data.profile)

#let v = "short"
#let kind(items, k) = items.filter(it => it.kind == k)

#section-education(data.education, variant: v)
#section-paragraph("Research Interests", data.profile.interests-sentence)
#section-entries("Research Experience", kind(data.experience, "research"), variant: v)
#section-publications(data.publications, variant: v, compact: true)
#section-awards("Selected Honors and Awards", data.awards, variant: v, compact: true)
#section-entries("Teaching Experience", kind(data.experience, "teaching"), variant: v, compact: true)
#section-talks(data.talks, summary: data.talks-summary, variant: v, compact: true)
#section-service(data.service, variant: v)
#section-skills(data.skills)
