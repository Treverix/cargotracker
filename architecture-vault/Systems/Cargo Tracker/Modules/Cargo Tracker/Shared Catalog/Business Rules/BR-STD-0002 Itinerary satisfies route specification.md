---
type: business_rule
purpose: An itinerary is acceptable when it starts at the origin, ends at the destination and arrives before the deadline
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
rule_type:
  - decision
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# BR-STD-0002 Itinerary satisfies route specification

`= this.purpose`

Code: `RouteSpecification#isSatisfiedBy(Itinerary)`.
