---
type: use_case
purpose: Register a handling event from any channel (REST, file upload, mobile form, JMS)
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
interactions:
  - "[[INT-STD-001 Submit handling event]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# UC-STD-001 Register handling event

`= this.purpose`

Code: `HandlingReportService#submitReport(HandlingReport)`, `UploadDirectoryScanner#processFiles()`, `EventLogger#submit()`.
