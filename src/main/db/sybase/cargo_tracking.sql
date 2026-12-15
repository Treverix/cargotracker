-- Illustrative Sybase (Transact-SQL) procedures for indexer marker tests.
-- Cargo Tracker does not use this file: it is not packaged and never loaded.
-- See architecture-vault/README.md.

-- @trace UC-TRK-001,
--   INT-TRK-001

create procedure dbo.ct_cargo_status
    @tracking_id varchar(255)
as
begin
    select c.trackingId, c.transport_status, c.routing_status, c.misdirected
      from Cargo c
     where c.trackingId = @tracking_id
end
GO

-- Registers a handling event only for known cargo, location and voyage.
-- @trace BR-STD-0001
CREATE PROCEDURE ct_register_handling_event
    @tracking_id varchar(255),
    @unlocode varchar(5),
    @voyage_number varchar(255) = null
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Cargo WHERE trackingId = @tracking_id)
        RAISERROR 20001 'Unknown cargo'
    ELSE IF NOT EXISTS (SELECT 1 FROM Location WHERE unlocode = @unlocode)
        RAISERROR 20002 'Unknown location'
    ELSE IF @voyage_number IS NOT NULL
        AND NOT EXISTS (SELECT 1 FROM Voyage WHERE voyage_number = @voyage_number)
        RAISERROR 20003 'Unknown voyage'
END
GO
