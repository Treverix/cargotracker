-- Illustrative Oracle (PL/SQL) routines for indexer marker tests.
-- Cargo Tracker does not use this file: it is not packaged and never loaded.
-- See architecture-vault/README.md.

-- @trace BR-HDL-0001
CREATE OR REPLACE PROCEDURE CT_OWNER.CT_REPORT_MISDIRECTED (
  p_tracking_id IN VARCHAR2
) AS
BEGIN
  UPDATE Cargo
     SET misdirected = 1
   WHERE trackingId = p_tracking_id;
END CT_REPORT_MISDIRECTED;
/

/* @trace INT-BOOK-002,
   BR-BOOK-0002 */
CREATE FUNCTION CT_JOURNEY_LONG_ENOUGH (
  p_booking_date IN DATE,
  p_arrival_deadline IN DATE
) RETURN NUMBER
IS
BEGIN
  IF TRUNC(p_arrival_deadline) - TRUNC(p_booking_date) >= 1 THEN
    RETURN 1;
  END IF;
  RETURN 0;
END CT_JOURNEY_LONG_ENOUGH;
/
