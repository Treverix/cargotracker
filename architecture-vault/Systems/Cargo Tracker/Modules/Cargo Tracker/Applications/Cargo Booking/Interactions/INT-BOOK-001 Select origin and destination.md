---
type: interaction
purpose: The user chooses origin and destination from the shipping locations
scope: application
owner: "[[APP-002 Cargo Booking]]"
parent: "[[UC-BOOK-001 Book new cargo]]"
maturity: 1
trigger: user
business_rules:
  - "[[BR-BOOK-0001 Origin and destination differ]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# INT-BOOK-001 Select origin and destination

`= this.purpose`

Code: `Booking#getLocations()`, `booking/booking.xhtml`.
