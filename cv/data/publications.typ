// Publications, in the order they should be listed within each type.
//
// type:    "conference" | "workshop" | "journal" | "preprint"
// authors: "Family, Given" strings. Given names may be initials ("S. M.").
//          The author matching profile.author-key is bolded.
// venue:   full venue name; `short-venue` is used in the short CV if present.
// journal articles may set volume / issue / pages; conference papers pages / publisher.
// doi / url: the paper link (doi wins in the CV, url wins on the website).
// status:  free text for preprints, e.g. "In submission".
// Every publication is listed on the website (set `web: false` to hide one);
// featured: true highlights it there as part of your current research.
// highlight: true keeps it on the home page after it is 2+ years old
//          (all papers are always listed on publications.html).
// links:   extra buttons, e.g. ((label: "Code", url: "https://github.com/..."),
//          (label: "Poster", url: "talks/icml-2026-poster.pdf"),)

#let publications = (
  // ---- Conference and workshop papers ----
  (
    type: "conference",
    title: "Activation-Free Backbones for Image Recognition: Polynomial Alternatives within MetaFormer-Style Vision Models",
    authors: ("Wang, Jeffrey", "Gregory, Jonathan", "Chrysos, Grigorios"),
    venue: "International Conference on Machine Learning (ICML)",
    year: 2026,
    url: "https://icml.cc/virtual/2026/poster/65238",
    featured: true,
    highlight: true,
  ),
  (
    type: "workshop",
    title: "The Limits of Information-Flow Control Enforcement for Agentic Systems",
    authors: ("Gregory, Jonathan", "Domico, Kyle", "Li, Kunyang", "Noirot Ferrand, Jean-Charles", "McDaniel, Patrick"),
    venue: "Proceedings of the Inaugural Workshop on Agentic AI in Offensive and Defensive Cyber Operations (AIDC 2026)",
    year: 2026,
    month: "December",
    publisher: "IEEE",
    url: "https://arxiv.org/abs/2611.10395",
    links: ((label: "Slides", url: "talks/2026-aidc-slides.pdf"),),
    featured: true,
  ),
  (
    type: "conference",
    title: "Autonomous Cyberattack with Security-Augmented Generative Artificial Intelligence",
    authors: ("Gregory, Jonathan", "Liao, Qi"),
    venue: "IEEE International Conference on Cyber Security and Resilience (CSR)",
    year: 2024,
    pages: "270–275",
    doi: "10.1109/csr61664.2024.10679470",
  ),
  (
    type: "conference",
    title: "Adversarial Spam Generation Using Adaptive Gradient-Based Word Embedding Perturbations",
    authors: ("Gregory, Jonathan", "Liao, Qi"),
    venue: "IEEE International Conference on Artificial Intelligence, Blockchain, and Internet of Things (AIBThings)",
    short-venue: "IEEE AIBThings",
    year: 2023,
    pages: "1–5",
    doi: "10.1109/aibthings58340.2023.10292495",
  ),
  (
    type: "conference",
    title: "Evaluating the Effectiveness of an Object Detection Pipeline to Support Surveillance of Unintended Passage",
    authors: ("Jagadeesan, S. M.", "Leh, J.", "Gregory, Jonathan", "Eickholt, J.", "Zielinski, D. P."),
    venue: "IEEE 3rd International Conference on Computing and Machine Intelligence (ICMI)",
    short-venue: "IEEE ICMI",
    year: 2024,
    pages: "1–8",
    doi: "10.1109/icmi60790.2024.10585634",
  ),

  // ---- Journal articles ----
  (
    type: "journal",
    title: "IoT VisPerNet: Adversarial Perturbation Visualization for IoT Networks",
    authors: ("Gregory, Jonathan", "Auerbach, J.", "Liao, Qi"),
    venue: "International Journal of Information Security",
    year: 2025,
    volume: "25",
    issue: "1",
    doi: "10.1007/s10207-025-01171-4",
  ),
  (
    type: "journal",
    title: "A Real-Time Fish Detection System for Partially Dewatered Fish to Support Selective Fish Passage",
    authors: ("Gregory, Jonathan", "Miehls, S. M.", "Eickholt, J. L.", "Zielinski, D. P."),
    venue: "Sensors",
    year: 2025,
    volume: "25",
    issue: "4",
    pages: "1022",
    doi: "10.3390/s25041022",
  ),
  (
    type: "journal",
    title: "Advancing Fisheries Research and Management with Computer Vision: A Survey of Recent Developments and Pending Challenges",
    authors: ("Eickholt, J.", "Gregory, Jonathan", "Vemuri, K."),
    venue: "Fishes",
    year: 2025,
    volume: "10",
    issue: "2",
    pages: "74",
    doi: "10.3390/fishes10020074",
  ),
  (
    type: "journal",
    title: "Labeled Images of Emerged Salmonids in a Riverine Environment",
    authors: ("Jagadeesan, S. M.", "Gregory, Jonathan", "Leh, J.", "Eickholt, J.", "Zielinski, D. P."),
    venue: "BMC Research Notes",
    year: 2024,
    volume: "17",
    issue: "1",
    doi: "10.1186/s13104-024-07012-2",
  ),
  (
    type: "journal",
    title: "Bergman Kernels of Monomial Polyhedra",
    authors: ("Chakrabarti, Debraj", "Cinzori, I.", "Gaidhane, I.", "Gregory, Jonathan", "Wright, M."),
    venue: "Journal of Mathematical Analysis and Applications",
    year: 2024,
    volume: "531",
    issue: "1",
    pages: "127723",
    doi: "10.1016/j.jmaa.2023.127723",
  ),
  (
    type: "journal",
    title: "Semi-Automated Inquiry of Fish Launch Angle and Speed for Hazard Analysis",
    authors: ("Nallamothu, P.", "Gregory, Jonathan", "Leh, J.", "Zielinski, D. P.", "Eickholt, J. L."),
    venue: "Fishes",
    year: 2023,
    volume: "8",
    issue: "10",
    pages: "476",
    doi: "10.3390/fishes8100476",
  ),

  // ---- Preprints ----
  (
    type: "preprint",
    title: "MESA: Prioritizing Vulnerable Communication Channels for Securing Multi-Agent Systems",
    authors: ("Li, Kunyang", "Domico, Kyle", "Gregory, Jonathan", "McDaniel, Patrick"),
    status: "In submission",
    year: 2026,
    url: "https://arxiv.org/abs/2606.30602",
    featured: true,
  ),
)
