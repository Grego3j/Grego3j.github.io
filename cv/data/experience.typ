// Research and teaching positions. `kind` picks the CV section.
//
// Visibility flags, shared by every data file:
//   cv:    show in the full CV (cv.pdf).              Default: true
//   short: show in the short CV (cv-short.pdf).       Default: same as cv
//   web:   show on the website.                       Default: false
//   highlight: keep on the website's home page after it is 2+ years old.
//          (The home page otherwise shows only this year and last year;
//          publications.html and talks.html list everything.)
//
// `note` is shown next to the heading in the short CV's one-line layout.
// A bullet can be a plain string or (text: "...", short: false) to leave it
// out of the short CV only.

#let experience = (
  (
    kind: "research",
    title: "Security and Privacy Research Group",
    org: "University of Wisconsin-Madison",
    role: "Graduate Research Assistant Advised by Prof. Patrick McDaniel",
    start: "2026-03",
    end: "present",
    bullets: (
      "Conduct research on formal constraints for multi-agent AI systems, designing information-flow control (IFC) policies and security mechanisms that enforce deterministic security while preserving system utility.",
      "Build multi-agent AI systems and create datasets that measure IFC security and utility in these systems.",
      "Collaborate on SRC- and DARPA-funded multi-institutional hardware security research projects with collaborators across universities.",
    ),
  ),
  (
    kind: "research",
    title: "Privacy-Preserving ML Research",
    org: "University of Wisconsin-Madison",
    role: "Research Collaborator with Prof. Grigoris Chrysos",
    start: "2025-10",
    end: "2026-08",
    bullets: (
      "Proposed and ran encryption experiments for activation-free, polynomial vision models designed to run under fully homomorphic encryption (FHE).",
      "Co-authored a publication on this research accepted to the Forty-Third International Conference on Machine Learning (ICML 2026).",
    ),
  ),
  (
    kind: "research",
    title: "Central Applied Machine Learning Lab",
    org: "Central Michigan University",
    role: "Undergraduate Computer Science Research Assistant to Dr. Jesse Eickholt",
    start: "2022-06",
    end: "2025-05",
    bullets: (
      "Conducted original research on fish surveillance using deep learning, which led to the creation of 6 open-source, research-grade computer vision datasets and 5 peer-reviewed publications.",
      "Trained and evaluated deep computer vision models for fish detection and classification as part of contracted work for the Great Lakes Fishery Commission (GLFC) and the United States Geological Survey (USGS).",
      (text: "Applied machine learning technologies to support fish detection, invasive species identification, and selective fish passage at waterways managed by the GLFC and USGS.", short: false),
      (text: "Developed an edge computing platform to support deep learning-assisted surveillance of fish at a selective passage site.", short: false),
      "Trained fish detection models that achieved a mean average precision above 96% and classification models that identified invasive sea lamprey and carp with high accuracy.",
    ),
  ),
  (
    kind: "research",
    title: "Independent Cybersecurity Research",
    org: "Central Michigan University",
    role: "Independent Cybersecurity Researcher with Dr. Qi Liao",
    start: "2023-01",
    end: "2024-05",
    bullets: (
      "Conducted independent research as part of coursework on computer security and cryptography, network security, and operating systems security.",
      "Investigated applications of generative AI to spam generation and automated penetration testing, and applications of adversarial machine learning to IoT networks.",
      "Published two first-author papers in international, peer-reviewed conferences (IEEE CSR 2024, IEEE AIBThings 2023) and a first-author article in the International Journal of Information Security (2025).",
    ),
  ),
  (
    kind: "research",
    title: "Summer Mathematics Research Lab",
    org: "Central Michigan University",
    role: "Undergraduate Mathematics Research Assistant to Dr. Debraj Chakrabarti",
    start: "2023-06",
    end: "2023-08",
    bullets: (
      "Assisted in developing a generalized formula to explicitly compute the Bergman kernels of n-dimensional monomial polyhedra in an NSF-funded summer research project.",
      "Developed Python programs to validate the derived formulas and exhaustively compare formula outputs for equivalence; co-authored a publication in the Journal of Mathematical Analysis and Applications.",
    ),
  ),

  // ---- Teaching ----
  (
    kind: "teaching",
    title: "Graduate Teaching Assistant",
    org: "University of Wisconsin-Madison",
    role: "Graduate Teaching Assistant for Computer Science",
    note: "CS 240, CS 200",
    start: "2025-08",
    end: "2026-05",
    bullets: (
      "Led discussion sessions for CS 240: Discrete Mathematics and CS 200: Programming I.",
      "Held office hours and graded written work for undergraduate students.",
    ),
  ),
  (
    kind: "teaching",
    title: "Supplemental Instruction",
    org: "Central Michigan University",
    role: "Supplemental Instruction Leader for Computer Science",
    note: "CPS 181",
    start: "2022-08",
    end: "2022-12",
    short: false,
    bullets: (
      "Led instructional sessions and prepared supplemental instruction activities for CPS 181: Introduction to Data Structures.",
      "Tutored students individually and in groups on introductory Java, data structure, and algorithm concepts.",
    ),
  ),
)
