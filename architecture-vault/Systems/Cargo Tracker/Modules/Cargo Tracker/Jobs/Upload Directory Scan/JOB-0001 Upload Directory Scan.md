---
type: job
purpose: Reads handling event files from the upload directory every two minutes
scope: module
owner: "[[MOD-01 Cargo Tracker Web Application]]"
parent: "[[MOD-01 Cargo Tracker Web Application]]"
maturity: 1
trigger_type: scheduled
use_cases:
  - "[[UC-STD-001 Register handling event]]"
created: 2026-12-15T13:00
updated: 2026-12-15T13:00
---

# JOB-0001 Upload Directory Scan

`= this.purpose`

Code: `interfaces/handling/file/UploadDirectoryScanner` and the batch job `META-INF/batch-jobs/EventFilesProcessorJob.xml`.
