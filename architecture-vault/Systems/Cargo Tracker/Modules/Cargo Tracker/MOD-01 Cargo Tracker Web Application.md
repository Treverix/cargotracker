---
type: module
purpose: The cargo-tracker.war with all applications, services and jobs
scope: module
owner: "[[SYS-1 Cargo Tracker]]"
parent: "[[SYS-1 Cargo Tracker]]"
maturity: 1
short_name: CT
applications:
  - "[[APP-001 Cargo Administration]]"
  - "[[APP-002 Cargo Booking]]"
  - "[[APP-003 Public Cargo Tracking]]"
  - "[[APP-004 Mobile Event Logger]]"
services:
  - "[[SVC-0001 Handling Report Service]]"
  - "[[SVC-0002 Realtime Cargo Tracking Service]]"
  - "[[SVC-0003 Graph Traversal Service]]"
  - "[[SVC-0004 Handling Event Registration Consumer]]"
jobs:
  - "[[JOB-0001 Upload Directory Scan]]"
  - "[[JOB-0002 Cargo Inspection]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# MOD-01 Cargo Tracker Web Application

`= this.purpose`

Code: `pom.xml` and `src/main/webapp/WEB-INF/web.xml` (file-level MOD markers).
