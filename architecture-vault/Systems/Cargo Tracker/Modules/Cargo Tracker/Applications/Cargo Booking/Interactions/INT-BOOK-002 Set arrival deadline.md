---
type: interaction
purpose: The user picks the arrival deadline in a calendar
scope: application
owner: "[[APP-002 Cargo Booking]]"
parent: "[[UC-BOOK-001 Book new cargo]]"
maturity: 1
trigger: user
business_rules:
  - "[[BR-BOOK-0002 Journey lasts at least one day]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# INT-BOOK-002 Set arrival deadline

`= this.purpose`

Code: `Booking#deadlineUpdated()`, `booking/booking-date.xhtml`, SQL `CT_JOURNEY_LONG_ENOUGH`.
