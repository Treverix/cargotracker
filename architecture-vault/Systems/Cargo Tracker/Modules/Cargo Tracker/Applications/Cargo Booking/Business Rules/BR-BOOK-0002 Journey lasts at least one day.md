---
type: business_rule
purpose: The arrival deadline must be at least one day after the booking date
scope: application
owner: "[[APP-002 Cargo Booking]]"
parent: "[[INT-BOOK-002 Set arrival deadline]]"
maturity: 1
rule_type:
  - validation
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# BR-BOOK-0002 Journey lasts at least one day

`= this.purpose`

Code: `Booking#deadlineUpdated()`, SQL function `CT_JOURNEY_LONG_ENOUGH`.
