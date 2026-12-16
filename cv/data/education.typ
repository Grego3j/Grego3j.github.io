// Dates are "YYYY-MM", "YYYY", or "present". Use `when: "..."` to override
// the displayed date with free text.

#let education = (
  (
    institution: "University of Wisconsin-Madison",
    location: "Madison, WI",
    start: "2025-08",
    end: "present",
    degrees: (
      (name: "Ph.D. in Computer Science", note: "Expected May 2030", gpa: "4.0/4.0"),
      (name: "M.S. in Computer Science", note: "Expected May 2027"),
    ),
    details: ("Advisor: Prof. Patrick McDaniel", "NSF Graduate Research Fellow"),
  ),
  (
    institution: "Central Michigan University",
    location: "Mount Pleasant, MI",
    start: "2020-08",
    end: "2025-05",
    degrees: (
      (name: "B.S. in Computer Science, B.S. in Cybersecurity, B.S. in Mathematics", gpa: "4.0/4.0"),
    ),
  ),
)
