// Publications, in the order they should be listed within each type.
//
// type:    "conference" | "workshop" | "journal" | "preprint"
// authors: "Family, Given" strings. Given names may be initials ("S. M.").
//          The author matching profile.author-key is bolded.
// venue:   full venue name; `short-venue` is used in the short CV if present.
// journal articles may set volume / issue / pages; conference papers pages / publisher.
// doi / url: the paper link (doi wins in the CV, url wins on the website).
// arxiv:   arXiv id, e.g. "2611.10395" (adds an arXiv button).
// code:    code repository URL (adds a Code button on the site and in the CV).
// abstract: shown behind an "Abstract" button on the website. Paste it from
//          the paper. A "Cite" button with generated BibTeX is always shown.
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
    code: "https://github.com/jjwang8/PolyNeXt",
    links: ((label: "Project", url: "https://jjwang8.github.io/PolyNeXt/"),),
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
    arxiv: "2611.10395",
    code: "https://github.com/Grego3j/The-Limits-of-Information-Flow-Control-Enforcement-in-Agentic-Systems",
    links: ((label: "Slides", url: "talks/2026-aidc-slides.pdf"),),
    abstract: "Information-flow control (IFC) is a promising approach to enforce policy in agentic AI systems. However, IFC suffers from label creep, a phenomenon where monotonically increasing security labels propagate through a system and progressively limit its utility. Label creep in agentic AI systems can be mitigated using two major strategies: (1) improved system design and (2) label declassification. In this paper, we characterize how far system design alone can mitigate label creep in agentic systems. Specifically, we measure how system topology, scale, and agent composition affect utility loss and security enforcement cost proxies for conservative IFC enforcement in a stateful agentic system simulator. We develop a pipeline to systematically vary these features and measure their impacts on label propagation. Our results demonstrate strong associations between structural graph features and our IFC utility loss metric (up to a Spearman correlation |ρ| of 0.96) and show that system size and tool allocation substantially affect how labels propagate. These findings identify design choices to reduce IFC utility loss, but they also demonstrate that system design alone cannot fully prevent utility loss due to monotonic label propagation. This motivates the development of label declassification mechanisms that aid these design choices and diminish IFC utility cost.",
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
    title: "MESA: Prioritizing Security-Critical Communication Channels in Multi-Agent Systems",
    authors: ("Li, Kunyang", "Domico, Kyle", "Gregory, Jonathan", "McDaniel, Patrick"),
    status: "In submission",
    year: 2026,
    arxiv: "2606.30602",
    abstract: "Today, multi-agent systems (MAS) are becoming increasingly capable by exchanging, critiquing, and aggregating intermediate information. However, this internal communication is both a source of capability and an emerging attack surface. Harmful content can be transformed and propagated through messages among legitimate agents. Applying costly defenses everywhere incurs latency and performance degradation. A question therefore arises: which inter-agent information flows should defenders prioritize? In this paper, we introduce MESA, a novel allocation layer that ranks internal communication channels by security criticality. MESA requires no attack traces; it combines lightweight graph-theoretic features from the communication topology with workflow-aware features capturing runtime behavior from execution probes. Our study spans eight topologies, three application domains, five standard open-weight models, and diverse attack configurations. In customer service, monitoring the top 10% of MESA-ranked channels covers more than twice as many successful attacks as random allocation. Further, integrated with a runtime detector, MESA prevents approximately 18.2 percentage points more attacks while maintaining 93.3% accuracy. Results hold under adaptive attackers and transfer to LangGraph, a real-world orchestration framework. Together, these results show that security-critical information flows are often concentrated in MAS and can be identified without attack traces, enabling effective edge-level defense allocation.",
    featured: true,
  ),
)
