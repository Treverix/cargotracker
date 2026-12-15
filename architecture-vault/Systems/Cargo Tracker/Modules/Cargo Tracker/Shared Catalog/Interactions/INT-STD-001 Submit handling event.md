---
type: interaction
purpose: A handling event (tracking ID, location, voyage, type, completion time) is submitted for registration
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
trigger: system
business_rules:
  - "[[BR-STD-0001 Handling event needs known cargo location and voyage]]"
  - "[[BR-STD-0003 Load and unload need a voyage]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# INT-STD-001 Submit handling event

`= this.purpose`

Code: `HandlingReportService#submitReport(HandlingReport)`, `EventLogger#submit()`, `event-logger/index.xhtml`.
