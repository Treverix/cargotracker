---
type: job
purpose: Inspects a cargo after each handling event
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
parent: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
trigger_type: jms
use_cases:
  - "[[UC-HDL-001 Inspect handled cargo]]"
created: 2026-12-15T13:00
updated: 2026-12-28T22:20
---

# JOB-0002 Cargo Inspection

`= this.purpose`

Code: `infrastructure/messaging/jms/CargoHandledConsumer` and `application/internal/DefaultCargoInspectionService`.
