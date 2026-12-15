---
type: business_rule
purpose: Load and unload events require a voyage; receive, claim and customs events must not have one
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
rule_type:
  - constraint
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# BR-STD-0003 Load and unload need a voyage

`= this.purpose`

Code: enum `HandlingEvent.Type`.
