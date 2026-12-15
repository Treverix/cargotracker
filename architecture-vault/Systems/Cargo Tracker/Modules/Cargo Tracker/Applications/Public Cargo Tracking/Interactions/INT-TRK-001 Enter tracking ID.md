---
type: interaction
purpose: The customer enters a tracking ID and starts the search
scope: application
owner: "[[APP-003 Public Cargo Tracking]]"
parent: "[[UC-TRK-001 Track cargo]]"
maturity: 1
trigger: user
business_rules:
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# INT-TRK-001 Enter tracking ID

`= this.purpose`

Code: `Track#onTrackById()`, `public/track.xhtml`, Sybase procedure `ct_cargo_status`.
