// Who you are. Used by the CV header and the website's "About Me" section.
//
// Rich-text strings (bio, interests, news, bullets) understand a tiny markup
// that both the CV and the website render the same way:
//   *bold*   _italic_   [link text](https://url)   -- (en dash)

#let profile = (
  name: "Jonathan Gregory",
  // How your name appears in author lists; it is bolded in citations.
  author-key: "Gregory, Jonathan",

  location: "Madison, WI",
  email: "jgregory8@wisc.edu",
  website: "https://jonathan-d-gregory.com",

  // Website header lines under your name.
  headline: (
    "Computer Science PhD Student",
    "University of Wisconsin-Madison",
    "jgregory8 at wisc dot edu",
  ),

  // `cv: true` puts the link in the CV header (shown as `display`);
  // `web: true` makes it a button on the website; `icon` is a Font Awesome
  // (fontawesome.com/icons) or Academicons (jpswalsh.github.io/academicons)
  // class shown on that button.
  links: (
    (label: "LinkedIn", icon: "fa-brands fa-linkedin", url: "https://www.linkedin.com/in/jonathan-d-gregory/",
     display: "www.linkedin.com/in/jonathan-d-gregory", cv: true, web: true),
    (label: "Website", url: "https://jonathan-d-gregory.com",
     display: "jonathan-d-gregory.com", cv: true, web: false),
    (label: "GitHub", icon: "fa-brands fa-github", url: "https://github.com/Grego3j", web: true),
    (label: "Short CV", icon: "fa-solid fa-file-lines", url: "cv-short.pdf", web: true),
    (label: "Full CV", icon: "ai ai-cv", url: "cv.pdf", web: true),
    (label: "Google Scholar", icon: "ai ai-google-scholar", url: "https://scholar.google.com/citations?user=LylXir4AAAAJ&hl=en", web: true),
    (label: "ORCID", icon: "ai ai-orcid", url: "https://orcid.org/0009-0003-5958-9438", web: true),
    (label: "DBLP", icon: "ai ai-dblp", url: "https://dblp.org/pid/294/6764.html", web: true),
    // The email button is assembled by JavaScript so bots can't scrape it.
    (label: "Email", icon: "fa-solid fa-envelope", email: true, web: true),
  ),

  // Website "About Me" paragraphs.
  bio: (
    "I am a PhD student in Computer Science at the University of Wisconsin-Madison, where I am advised by [Prof. Patrick McDaniel](https://patrickmcdaniel.org) in the [Madison Security and Privacy Research Group](https://madsp.cs.wisc.edu). Prior to beginning my graduate studies, I received bachelor's degrees in Computer Science, Cybersecurity, and Mathematics from Central Michigan University.",
    "My current research focuses on the security of multi-agent systems. My research interests include:",
  ),
  bio-closing: "I am grateful to be supported as a NSF GRFP fellow.",

  // Research interests, most central first. The CV joins them into a
  // sentence; the website shows them as a list under the bio.
  interests: (
    "Multi-agent security",
    "Information-flow control",
    "AI security",
    "Secure and trustworthy AI",
    "Adversarial and robust machine learning",
    "Privacy-preserving machine learning",
    "Cybersecurity and cryptography",
    "Computer vision",
  ),
)
