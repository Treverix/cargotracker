---
type: interaction
purpose: The admin picks one of the proposed routes
scope: application
owner: "[[APP-001 Cargo Administration]]"
parent: "[[UC-ADM-001 Route cargo]]"
maturity: 1
trigger: user
business_rules:
  - "[[BR-STD-0002 Itinerary satisfies route specification]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# INT-ADM-001 Select itinerary

`= this.purpose`

Code: `ItinerarySelection#assignItinerary(int)`, `admin/selectItinerary.xhtml`.
