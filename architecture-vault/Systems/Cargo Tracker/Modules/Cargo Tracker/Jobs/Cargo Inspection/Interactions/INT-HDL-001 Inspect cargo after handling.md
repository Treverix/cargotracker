---
type: interaction
purpose: The system recalculates the delivery and raises misdirected or unloaded-at-destination events
scope: application
owner: "[[JOB-0002 Cargo Inspection]]"
parent: "[[UC-HDL-001 Inspect handled cargo]]"
maturity: 1
trigger: system
business_rules:
  - "[[BR-HDL-0001 Misdirected cargo detection]]"
  - "[[BR-STD-0002 Itinerary satisfies route specification]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# INT-HDL-001 Inspect cargo after handling

`= this.purpose`

Code: `DefaultCargoInspectionService#inspectCargo(TrackingId)`.
