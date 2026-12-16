// Full academic CV -> cv.pdf
// Reorder, add, or remove sections here; content lives in cv/data/.

#import "template.typ": *
#import "data.typ": data

#show: cv-doc.with(data.profile)

#let v = "full"
#let kind(items, k) = items.filter(it => it.kind == k)

#section-education(data.education, variant: v)
#section-paragraph("Research Interests", data.profile.interests-sentence)
#section-entries("Research Experience", kind(data.experience, "research"), variant: v)
#section-publications(data.publications, variant: v)
#section-awards("Honors and Awards", data.awards, variant: v)
#section-entries("Teaching Experience", kind(data.experience, "teaching"), variant: v)
#section-talks(data.talks, variant: v)
#section-service(data.service, variant: v)
#section-entries("Academic and Professional Affiliations", kind(data.activities, "affiliation"), variant: v)
#section-entries("Leadership", kind(data.activities, "leadership"), variant: v)
#section-entries("Volunteer Service", kind(data.activities, "volunteer"), variant: v)
#section-skills(data.skills)
