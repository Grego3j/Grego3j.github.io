// Conference presentations, newest first. The full CV and the website list
// each entry (set `web: false` to hide one from the site); the short CV shows
// only `talks-summary`, so update it by hand when you add a talk.
//
// Slides and posters: put the file in the repo's talks/ folder and list it in
// `links`. It shows as a button on the website and a link in the full CV.
//   links: (
//     (label: "Slides", url: "talks/2026-prism-lightning-talk.pdf"),
//     (label: "Poster", url: "talks/2026-prism-poster.pdf"),
//   ),
// A url starting with https:// (Google Slides, a video, ...) works too.

#let talks-summary = "Presented research at AIDC 2026 (co-located with ACSAC), the PRISM Annual Review 2026 (poster and lightning talk), IEEE CSR 2024, IEEE AIBThings 2023, the American Fisheries Society 153rd Annual Meeting (2023), and the Young Mathematicians Conference 2023 (The Ohio State University)."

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
    bullets: (
      "Presented the work-in-progress paper \"The Limits of Information-Flow Control Enforcement in Agentic AI Systems,\" showing that system design alone (direct links, isolating sensitive tools, and balancing utility against enforcement cost) reduces but cannot eliminate utility loss under information-flow control.",
    ),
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
    bullets: (
      "Presented a poster and lightning talk, \"The Limits of Information-Flow Control Enforcement in Agentic AI Systems,\" on how topology, agent count, and tool allocation shape utility loss and enforcement cost under information-flow control in multi-agent AI systems.",
    ),
  ),
  (
    title: "2024 IEEE International Conference on Cyber Security and Resilience (CSR)",
    location: "London, UK",
    when: "Sept. 2–4, 2024",
    bullets: (
      "Presented \"Autonomous Cyberattack with Security-Augmented Generative Artificial Intelligence\" on using a large language model to automate penetration testing.",
    ),
  ),
  (
    title: "2024 IEEE 3rd International Conference on Computing and Machine Intelligence (ICMI)",
    location: "Central Michigan University, Mount Pleasant, MI",
    when: "Apr. 13–14, 2024",
    bullets: (
      "Supported the presentation of my lab's research \"Evaluating the Effectiveness of an Object Detection Pipeline to Support Surveillance of Unintended Passage.\"",
    ),
  ),
  (
    title: "2023 IEEE International Conference on Artificial Intelligence, Blockchain, and Internet of Things (AIBThings)",
    location: "Central Michigan University, Mount Pleasant, MI",
    when: "Sept. 16–17, 2023",
    bullets: (
      "Presented \"Adversarial Spam Generation Using Adaptive Gradient-Based Word Embedding Perturbations\" on applications of adversarial machine learning to spam generation.",
    ),
  ),
  (
    title: "American Fisheries Society 153rd Annual Meeting",
    location: "Grand Rapids, MI",
    when: "Aug. 20–24, 2023",
    bullets: (
      "Delivered \"Advances in Commodity Computing Software and Hardware to Aid Selective Passage\" on technologies to support autonomous fish selection and monitoring.",
    ),
  ),
  (
    title: "Young Mathematicians Conference 2023",
    location: "The Ohio State University, Columbus, OH",
    when: "Aug. 15–17, 2023",
    bullets: (
      "Presented \"Bergman Kernels of Higher-Dimensional Monomial Polyhedra\" on a novel formula to explicitly compute the Bergman kernel of any n-dimensional monomial polyhedron.",
    ),
  ),
)
