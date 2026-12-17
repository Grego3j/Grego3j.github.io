// Professional service, grouped by `group` (groups appear in first-seen order).
// `url` links the item; `links` are extra (label, url) pairs shown as
// sub-items on the website.
// Home page: items with `highlight: true` are shown as highlights, followed by
// the 5 most recent other items. service.html lists everything.

#let service = (
  (
    group: "Session Chair",
    highlight: true,
    title: "Workshop on Agentic AI in Offensive and Defensive Cyber Operations (AIDC 2026)",
    when: "2026",
    url: "https://aidcworkshop.github.io",
    web: true,
  ),
  (
    group: "Outreach and Mentoring",
    title: "University of Wisconsin-Madison NSF GRFP Q&A Panelist",
    when: "2027",
    links: (
      (label: "Personal, Relevant Background, and Future Goals Statement", url: "GRFP_Personal_Final.pdf"),
      (label: "Graduate Research Plan", url: "GRFP_ResearchProposal_Final.pdf"),
    ),
    web: true,
  ),
  (
    group: "Workshop Reviewer",
    title: "ICLR 2026 Workshop on Agentic AI in the Wild: From Hallucinations to Reliable Autonomy",
    when: "2026",
    url: "https://hallucination-reliable-agentic-ai.github.io/#about",
    web: true,
  ),
  (
    group: "Workshop Reviewer",
    title: "NeurIPS 2026 Workshop on Foundations of Language Model Security",
    when: "2026",
    url: "https://flmsec.github.io",
    web: true,
  ),
  (
    group: "Workshop Reviewer",
    title: "NeurIPS 2026 Third Workshop on Agents in the Wild: Safety, Security, and Beyond",
    when: "2026",
    url: "https://agentwild-workshop.github.io/neurips2026/",
    web: true,
  ),
  (
    group: "Artifact Review Committee",
    title: "27th Privacy Enhancing Technologies Symposium (PETS 2027)",
    when: "2027",
    url: "https://www.petsymposium.org/cfp27.php",
    web: true,
  ),
  (
    group: "External Reviewer",
    title: "Oakland University Research Committee Faculty Fellowship",
    when: "2025",
    web: true,
  ),
)
