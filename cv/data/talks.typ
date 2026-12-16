// Conference presentations, newest first. Each entry is the venue, location,
// date, and what was presented: `format` (e.g. "Paper talk", "Poster") and
// `work` (the title presented). The full CV and the website list each entry (set `web: false` to hide one from the site); the short CV shows
// only `talks-summary`, so update it by hand when you add a talk.
//
// Slides and posters: put the file in the repo's talks/ folder and list it in
// `links`. It shows as a button on the website and a link in the full CV.
//   links: (
//     (label: "Slides", url: "talks/2026-prism-lightning-talk.pdf"),
//     (label: "Poster", url: "talks/2026-prism-poster.pdf"),
//   ),
// A url starting with https:// (Google Slides, a video, ...) works too.

#let talks-summary = "Presented research at AIDC 2026 (co-located with ACSAC), the PRISM Annual Review 2026 (poster and lightning talk), the UW-Madison SACM / WACM Computer Science Research Symposium 2026 (poster), IEEE CSR 2024, IEEE AIBThings 2023, the American Fisheries Society 153rd Annual Meeting (2023), and the Young Mathematicians Conference 2023 (The Ohio State University)."

#let talks = (
  (
    title: "Inaugural Workshop on Agentic AI in Offensive and Defensive Cyber Operations (AIDC 2026)",
    location: "Los Angeles, CA (co-located with ACSAC 2026)",
    date: "2026-12",
    when: "Dec. 7, 2026",
    links: (
      (label: "Slides", url: "talks/2026-aidc-slides.pdf"),
      (label: "Workshop", url: "https://aidcworkshop.github.io"),
    ),
    format: "Work-in-progress paper talk",
    work: "The Limits of Information-Flow Control Enforcement for Agentic Systems",
  ),
  (
    title: "PRISM Annual Review 2026",
    location: "University of California San Diego, San Diego, CA",
    date: "2026-11",
    when: "Nov. 4, 2026",
    links: (
      (label: "Slides", url: "talks/2026-prism-lightning-talk.pdf"),
      (label: "Poster", url: "talks/2026-prism-poster.pdf"),
    ),
    format: "Poster and lightning talk",
    work: "The Limits of Information-Flow Control Enforcement in Agentic AI Systems",
  ),
  (
    title: "SACM / WACM Computer Science Research Symposium",
    location: "University of Wisconsin-Madison, Madison, WI",
    date: "2026-10",
    when: "Oct. 30, 2026",
    links: (
      (label: "Program", url: "https://drive.google.com/file/d/1nc4IvatKc0VVi8OC1kAunJdHxTxw9e3N/view"),
    ),
    format: "Poster",
    work: "The Limits of Information-Flow Control Enforcement in Agentic AI Systems",
  ),
  (
    title: "2024 IEEE International Conference on Cyber Security and Resilience (CSR)",
    location: "London, UK",
    when: "Sept. 2–4, 2024",
    format: "Paper talk",
    work: "Autonomous Cyberattack with Security-Augmented Generative Artificial Intelligence",
  ),
  (
    title: "2024 IEEE 3rd International Conference on Computing and Machine Intelligence (ICMI)",
    location: "Central Michigan University, Mount Pleasant, MI",
    when: "Apr. 13–14, 2024",
    format: "Co-authored paper (presented by lab member)",
    work: "Evaluating the Effectiveness of an Object Detection Pipeline to Support Surveillance of Unintended Passage",
  ),
  (
    title: "2023 IEEE International Conference on Artificial Intelligence, Blockchain, and Internet of Things (AIBThings)",
    location: "Central Michigan University, Mount Pleasant, MI",
    when: "Sept. 16–17, 2023",
    format: "Paper talk",
    work: "Adversarial Spam Generation Using Adaptive Gradient-Based Word Embedding Perturbations",
  ),
  (
    title: "American Fisheries Society 153rd Annual Meeting",
    location: "Grand Rapids, MI",
    when: "Aug. 20–24, 2023",
    format: "Talk",
    work: "Advances in Commodity Computing Software and Hardware to Aid Selective Passage",
  ),
  (
    title: "Young Mathematicians Conference 2023",
    location: "The Ohio State University, Columbus, OH",
    when: "Aug. 15–17, 2023",
    format: "Talk",
    work: "Bergman Kernels of Higher-Dimensional Monomial Polyhedra",
  ),
)
