// Affiliations, leadership, and volunteer work. `kind` picks the CV section.
// These appear only in the full CV. Items with `cv: false` are kept for the
// record but not shown.

#let activities = (
  // ---- Academic and professional affiliations ----
  (
    kind: "affiliation",
    title: "Central Michigan University Honors Program",
    role: "Centralis Scholar",
    start: "2020-08",
    end: "2025-05",
    bullets: (
      "Engaged in over 120 hours of community service.",
      "Completed rigorous graduate coursework in computer science as an undergraduate.",
      "Completed an independent, research-grade capstone project published in MDPI _Sensors_, a peer-reviewed Q1 journal.",
      "Participated in an immersive study abroad course in Germany (summer 2024) focused on cultural interchange and historical analysis.",
    ),
  ),
  (
    kind: "affiliation",
    title: "Association for Computing Machinery Registered Student Organization",
    cv: false,
    role: "Member of the Executive Board, Student Government Association Representative",
    start: "2023-08",
    end: "2025-05",
    bullets: (
      "Planned meetings and organized sessions aimed at increasing member coding capabilities.",
      "Led sessions on the history and applications of artificial intelligence.",
      "Helped prepare members to participate in regional coding competitions.",
    ),
  ),
  (
    kind: "affiliation",
    title: "Institute of Electrical and Electronics Engineers Registered Student Organization",
    cv: false,
    role: "Student Member",
    start: "2023-08",
    end: "2025-05",
    bullets: (
      "Attended meetings and local IEEE conferences.",
      "Participated in hackathon competitions, resulting in one \"Best in Category\" award for the club.",
    ),
  ),

  // ---- Leadership ----
  (
    kind: "leadership",
    title: "CMU College of Science and Engineering Student Advisory Board",
    role: "Student Representative for the Department of Mathematics",
    start: "2024-08",
    end: "2025-05",
    bullets: (
      "Collaborated with representatives from other departments in the College of Science and Engineering (CSE) to improve student experiences and increase engagement.",
      "Met monthly with the associate dean of the CSE to discuss improvements and plan events raising awareness of opportunities for students.",
    ),
  ),
  (
    kind: "leadership",
    title: "Central Michigan University Student Government Association",
    role: "Representative for the Association for Computing Machinery Student Organization",
    start: "2023-09",
    end: "2025-05",
    bullets: (
      "Worked with representatives and senators in the Student Government Association (SGA) to create legislation and address campus-wide issues.",
      "Helped plan campus sustainability events as a member of the SGA Sustainability Committee.",
    ),
  ),

  // ---- Volunteer service ----
  (
    kind: "volunteer",
    title: "PoWeR! Book Bags",
    cv: false,
    role: "Inventory and Transportation Volunteer",
    start: "2016-03",
    end: "2025-08",
    bullets: (
      "Unloaded, organized, and delivered literacy materials for a children's literacy nonprofit in northern Michigan, and assisted with IT operations as needed.",
    ),
  ),
  (
    kind: "volunteer",
    title: "Grand Traverse Regional Land Conservancy",
    role: "Volunteer",
    start: "2021-11",
    end: "2025-08",
    bullets: (
      "Assisted with trail building and maintenance for a regional conservation nonprofit.",
    ),
  ),
)
