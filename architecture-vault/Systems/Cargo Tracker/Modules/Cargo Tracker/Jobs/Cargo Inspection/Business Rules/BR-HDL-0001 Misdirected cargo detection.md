---
type: business_rule
purpose: A handling event that the itinerary does not expect marks the cargo as misdirected
scope: application
owner: "[[JOB-0002 Cargo Inspection]]"
parent: "[[INT-HDL-001 Inspect cargo after handling]]"
maturity: 1
rule_type:
  - decision
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# BR-HDL-0001 Misdirected cargo detection

`= this.purpose`

Code: `Itinerary#isExpected(HandlingEvent)`, Oracle procedure `CT_REPORT_MISDIRECTED`.
