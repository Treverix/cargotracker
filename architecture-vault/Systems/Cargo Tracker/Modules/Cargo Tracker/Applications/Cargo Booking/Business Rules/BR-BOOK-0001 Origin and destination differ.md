---
type: business_rule
purpose: A cargo cannot be booked with the same origin and destination
scope: application
owner: "[[APP-002 Cargo Booking]]"
maturity: 1
rule_type:
  - constraint
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# BR-BOOK-0001 Origin and destination differ

`= this.purpose`

Code: `Booking#getLocations()`, `Booking#register()`, constructor `RouteSpecification(Location,Location,LocalDate)`.
