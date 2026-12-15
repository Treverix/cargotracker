---
type: business_rule
purpose: A handling event can only be created for an existing cargo, location and (if given) voyage
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
rule_type:
  - validation
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# BR-STD-0001 Handling event needs known cargo location and voyage

`= this.purpose`

Code: `HandlingEventFactory#createHandlingEvent(…)`, Sybase procedure `ct_register_handling_event`.
