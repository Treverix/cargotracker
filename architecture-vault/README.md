# Cargo Tracker architecture vault and trace markers

This folder and the `@trace` markers in the code turn this fork of Eclipse Cargo Tracker into the
public test repository for the documentation indexer (iterations 3 and 4, and the performance run).
The markers follow the marker grammar of the indexer backbone specification V1.2 (§6.3, §6.4) and
the shipped placement defaults (§4.6). Only comments were added to the application: no code,
configuration or rendering changed.

## Layout

```
architecture-vault/
  indexer.yml        configuration for this repository (vault = this folder, repository = ..)
  README.md          this file (not a documentation note: its name is not ID-shaped)
  Systems/           documentation root, 36 notes
src/main/db/         illustrative Oracle and Sybase routines with markers (not part of the build)
```

**Why the vault lives inside the fork.** One clone gives code and documentation at matching
revisions, one pull request reviews a marker together with the note it names, and no extra
repository is needed. The indexer ignores the vault during the code scan, because no `.md` file
matches a configured file type. The cost: the vault and the code share one Git revision, and the
fork is not a separate `master`-only vault repository like the real one. For `sync` tests
(iteration 5) the `todo` fixture with its own repositories remains the reference.

## Running the indexer

```
indexer --config architecture-vault/indexer.yml validate
```

The index is written to `target/indexer-index.json`, which is git-ignored, so a scan leaves the
clone clean (`dirty: false`).

**Expected result with the default configuration: no findings.** Every token resolves, every
placement is allowed, and no marker is unattached or on an abstract method. With
`NOTE-WITHOUT-MARKER` enabled the result stays empty: every marker-allowed note has at least one
marker, except `INT-TRK-002`, which opts out with `has_marker_in_code: false`. Inventory rules are
skipped (no inventory file is configured).

## Documentation model

| Code | Notes |
|---|---|
| SYS | `SYS-1 Cargo Tracker` |
| MOD | `MOD-01 Cargo Tracker Web Application` (the one `.war`) |
| IM, FEAT | `IM-01 Shipping Operations` groups `FEAT-01 Booking and Routing`, `FEAT-02 Cargo Tracking`, `FEAT-03 Handling Registration`; every entry point is in exactly one feature |
| APP | `APP-001 Cargo Administration`, `APP-002 Cargo Booking`, `APP-003 Public Cargo Tracking`, `APP-004 Mobile Event Logger` |
| SVC | `SVC-0001 Handling Report Service` (REST), `SVC-0002 Realtime Cargo Tracking Service` (SSE), `SVC-0003 Graph Traversal Service` (REST, pathfinder), `SVC-0004 Handling Event Registration Consumer` (JMS) |
| JOB | `JOB-0001 Upload Directory Scan` (scheduled), `JOB-0002 Cargo Inspection` (event-driven, JMS) |
| UC | `UC-ADM-001`, `UC-ADM-002`, `UC-BOOK-001`, `UC-TRK-001`, `UC-HDL-001`, shared `UC-STD-001 Register handling event` (used by APP-004, SVC-0001, SVC-0004, JOB-0001) |
| INT | `INT-ADM-001`, `INT-ADM-002`, `INT-BOOK-001`, `INT-BOOK-002`, `INT-TRK-001`, `INT-TRK-002` (opt-out), `INT-HDL-001`, shared `INT-STD-001` |
| BR | `BR-BOOK-0001`, `BR-BOOK-0002`, `BR-HDL-0001`, shared `BR-STD-0001` to `BR-STD-0003` |

Notes follow `Obsidian/Properties.md`: quoted wikilinks, lists for multi-value fields, `parent`
only where there is exactly one structural parent (shared `STD` notes have none). The note bodies
are short; they name the code that implements the note.

## Markers

Java paths are below `src/main/java/org/eclipse/cargotracker/` unless shown in full. "Line" is the
line holding `@trace`. Target names follow backbone §5.3.

| File | Line | Form | Tokens | Expected target |
|---|---|---|---|---|
| `interfaces/booking/web/Booking.java` | 28 | Javadoc tag line on class, annotations between | APP-002 | class `…interfaces.booking.web.Booking` |
| same | 59 | one-line block comment | INT-BOOK-001, BR-BOOK-0001 | method `#getLocations()` |
| same | 142 | `//`, two tokens | INT-BOOK-002, BR-BOOK-0002 | method `#deadlineUpdated()` |
| same | 156 | `//` group with continuation line | UC-BOOK-001, BR-BOOK-0001 | method `#register()` |
| same | 164 | inside a method body | (BR-BOOK-0001) | **not reported** (§6.3) |
| `interfaces/booking/facade/BookingServiceFacade.java` | 14 | `//` on an interface, two APP tokens | APP-001, APP-002 | class, kind `INTERFACE`; exempt from `MARKER-ON-ABSTRACT` (BQ-18) |
| `interfaces/booking/web/ListCargo.java` | 23 | `//` between Javadoc and annotations | APP-001 | class |
| `interfaces/booking/web/ItinerarySelection.java` | 60 | multi-line block comment with continuation | UC-ADM-001, INT-ADM-001, BR-STD-0002 | method `#assignItinerary(int)` |
| `interfaces/booking/web/ChangeDestination.java` | 81 | `//` | UC-ADM-002, INT-ADM-002 | method `#changeDestination()` |
| `interfaces/tracking/web/Track.java` | 32 | `//` between Javadoc and annotations | APP-003 | class |
| same | 71 | Javadoc tag line on method | UC-TRK-001, INT-TRK-001 | method `#onTrackById()` |
| `interfaces/handling/mobile/EventLogger.java` | 36 | multi-line block comment (`/* … */`, not Javadoc) | APP-004 | class |
| same | 195 | `//` | INT-STD-001 | method `#submit()` |
| `interfaces/handling/rest/HandlingReportService.java` | 24 | Javadoc tag line on class | SVC-0001 | class |
| same | 32 | `//`, annotations between | UC-STD-001, INT-STD-001 | method `#submitReport(HandlingReport)` |
| `interfaces/booking/sse/RealtimeCargoTrackingService.java` | 24 | `//` | SVC-0002 | class |
| `src/main/java/org/eclipse/pathfinder/api/GraphTraversalService.java` | 33 | `//` on a method with a long, annotated signature | SVC-0003 | method `org.eclipse.pathfinder.api.GraphTraversalService#findShortestPath(String,String,String)` (span test) |
| `infrastructure/messaging/jms/HandlingEventRegistrationAttemptConsumer.java` | 15 | `//`, multi-line annotation between | SVC-0004 | class |
| `infrastructure/messaging/jms/CargoHandledConsumer.java` | 21 | `//`, multi-line annotation between | JOB-0002 | class |
| `interfaces/handling/file/UploadDirectoryScanner.java` | 17 | Javadoc tag line on class | JOB-0001 | class |
| same | 24 | `//`, annotation with trailing comment between | UC-STD-001 | method `#processFiles()` |
| `application/internal/DefaultCargoInspectionService.java` | 23 | `//` continuation, `@Override` between | UC-HDL-001, INT-HDL-001 | method `#inspectCargo(TrackingId)` |
| `domain/model/cargo/Itinerary.java` | 57 | Javadoc tag line on method | BR-HDL-0001 | method `#isExpected(HandlingEvent)` |
| `domain/model/cargo/RouteSpecification.java` | 40 | Javadoc tag after `@param` tags | BR-BOOK-0001 | constructor `#RouteSpecification(Location,Location,LocalDate)` (overloaded with a no-argument constructor) |
| same | 67 | one-line block comment, `@Override` between | BR-STD-0002 | method `#isSatisfiedBy(Itinerary)` |
| `domain/model/handling/HandlingEvent.java` | 256 | `//` on a nested enum | BR-STD-0003 | class, kind `ENUM`, `…domain.model.handling.HandlingEvent.Type` |
| `domain/model/handling/HandlingEventFactory.java` | 39 | Javadoc tag after `@throws` tags | BR-STD-0001 | method `#createHandlingEvent(LocalDateTime,LocalDateTime,TrackingId,VoyageNumber,UnLocode,HandlingEvent.Type)` |
| `pom.xml` | 5 | XML comment | MOD-01 | file |
| `src/main/webapp/WEB-INF/web.xml` | 5 | XML comment, file has CRLF line endings | MOD-01 | file |
| `src/main/webapp/booking/booking.xhtml` | 14 | JSF comment before an element | INT-BOOK-001 | element `p:selectOneMenu` |
| `src/main/webapp/booking/booking-date.xhtml` | 11 | JSF comment with continuation line | UC-BOOK-001, INT-BOOK-002 | element `h:form` |
| same | 24 | JSF comment before a nested element | BR-BOOK-0002 | element `h:panelGrid` |
| `src/main/webapp/public/track.xhtml` | 12 | JSF comment | INT-TRK-001 | element `h:form` |
| `src/main/webapp/admin/route.xhtml` | 59 | JSF comment before a multi-line start tag | INT-ADM-001, BR-STD-0002 | element `ui:repeat` |
| `src/main/webapp/admin/dialogs/change_destination.xhtml` | 15 | `@trace` on its own line inside a multi-line comment | INT-ADM-002 | element `h:form` |
| `src/main/webapp/event-logger/index.xhtml` | 15 | JSF comment | INT-STD-001 | element `p:wizard` |
| `src/main/db/oracle/cargo_rules.sql` | 5 | `--` before `CREATE OR REPLACE PROCEDURE`, schema-qualified, ends at `/` | BR-HDL-0001 | procedure `CT_OWNER.CT_REPORT_MISDIRECTED` |
| same | 16 | `/* */` with continuation before `CREATE FUNCTION` | INT-BOOK-002, BR-BOOK-0002 | function `CT_JOURNEY_LONG_ENOUGH` |
| `src/main/db/sybase/cargo_tracking.sql` | 5 | `--` continuation, blank line before lower-case `create procedure`, ends at `GO` | UC-TRK-001, INT-TRK-001 | procedure `dbo.ct_cargo_status` |
| same | 19 | `--` group (description line, then marker) before `CREATE PROCEDURE` | BR-STD-0001 | procedure `ct_register_handling_event` |

`at` check: `Booking.java` has a class marker and three method markers, so `at` inside
`register()` lists the method marker first, then the class marker.

**No deliberate errors.** The iteration plan puts error cases and near misses in the tool's own
fixtures (`fixtures/todo`, `fixtures/rules/<RULE-ID>`). Keeping this repository clean makes
"no findings" its acceptance check and keeps the performance run free of noise. Error cases can be
added later on a separate branch if a realistic check needs them.

## Observations for the real application

1. **Facelets renders comments.** Cargo Tracker does not set `jakarta.faces.FACELETS_SKIP_COMMENTS`,
   so JSF markers appear in the HTML source sent to the browser. Inside components that turn every
   child into a cell or step (`h:panelGrid`, `p:wizard`, data tables) a comment also becomes an
   extra child. The JSF markers here are therefore placed only before elements whose parent renders
   children in sequence. The real application should check its setting before adding JSF markers.
2. **google-java-format joins Javadoc lines.** This project runs Spotless with google-java-format
   on every build. It rewraps Javadoc, so a continuation line in a Javadoc `@trace` tag is joined
   into one line (`Track.java` line 71). The result is still a valid marker. `//` and `/* */`
   comments are left alone, which is why the continuation cases use those forms.
3. **Batch job XML.** `META-INF/batch-jobs/EventFilesProcessorJob.xml` is the natural place for a
   JOB marker, but the shipped defaults allow only `class` and `method` for JOB, so it is not
   marked (compare I3-AC-04, `ejb-jar.xml`).
4. **SQL files are illustrative.** Cargo Tracker has no stored procedures (its only SQL file is the
   JPA load script, left untouched). The routines in `src/main/db/` were written for the tests, are
   not packaged and are never executed.
