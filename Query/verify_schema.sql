/* ============================================================================
   EventPro - Sprint 1 (S1-T5)
   File:        verify_schema.sql
   Database:    EventProDB (SQL Server)
   Description: Verifies every UNIQUE, CHECK, DEFAULT, and FOREIGN KEY
                constraint with ONE valid and ONE invalid test row each.
                All valid test rows run inside a transaction and are rolled
                back at the end so EventProDB remains clean.
   Prerequisite: Run schema.sql and seed_data.sql first.
   ============================================================================ */

USE EventProDB;
GO

SET NOCOUNT ON;
GO

PRINT '=== EventProDB Constraint Verification ===';
PRINT '';

BEGIN TRANSACTION;

/* ----------------------------------------------------------------------------
   1. Venue.Capacity CHECK (Capacity > 0)
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.Venue (VenueName, City, Capacity)
    VALUES (N'Test Valid Venue', N'Chennai', 50);
    PRINT '[PASS] Venue.Capacity valid (50) accepted.';
END TRY
BEGIN CATCH
    PRINT '[FAIL] Venue.Capacity valid (50) unexpectedly rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.Venue (VenueName, City, Capacity)
    VALUES (N'Test Invalid Venue', N'Chennai', 0);
    PRINT '[FAIL] Venue.Capacity invalid (0) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Venue.Capacity invalid (0) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   2. Event.VenueID FOREIGN KEY -> Venue.VenueID
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.Event (EventName, VenueID, EventDate)
    VALUES (N'Test Valid Event', 1, '2026-11-01 18:00:00');
    PRINT '[PASS] Event.VenueID valid (1) accepted.';
END TRY
BEGIN CATCH
    PRINT '[FAIL] Event.VenueID valid (1) unexpectedly rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.Event (EventName, VenueID, EventDate)
    VALUES (N'Test Invalid FK Event', 99999, '2026-11-01 18:00:00');
    PRINT '[FAIL] Event.VenueID invalid (99999) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Event.VenueID invalid (99999) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   3. Event.TicketsSold DEFAULT (0) & CHECK (TicketsSold >= 0)
      Event.Status DEFAULT ('Scheduled')
   ---------------------------------------------------------------------------- */
IF EXISTS (
    SELECT 1 FROM dbo.Event
    WHERE EventName = N'Test Valid Event'
      AND TicketsSold = 0
      AND Status = N'Scheduled'
)
    PRINT '[PASS] Event defaults applied (TicketsSold = 0, Status = Scheduled).';
ELSE
    PRINT '[FAIL] Event defaults NOT applied correctly!';

BEGIN TRY
    INSERT INTO dbo.Event (EventName, VenueID, EventDate, TicketsSold)
    VALUES (N'Test Negative Tickets Event', 1, '2026-11-02 18:00:00', -5);
    PRINT '[FAIL] Event.TicketsSold invalid (-5) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Event.TicketsSold invalid (-5) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   4. Attendee.Email UNIQUE
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.Attendee (FirstName, LastName, Email)
    VALUES (N'Unique', N'Tester', N'unique.tester@example.com');
    PRINT '[PASS] Attendee.Email valid (unique) accepted.';
END TRY
BEGIN CATCH
    PRINT '[FAIL] Attendee.Email valid (unique) unexpectedly rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.Attendee (FirstName, LastName, Email)
    VALUES (N'Duplicate', N'Tester', N'aarav.menon@example.com');
    PRINT '[FAIL] Attendee.Email invalid (duplicate) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Attendee.Email invalid (duplicate) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   5. Ticket.Price CHECK (Price >= 0)
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate)
    VALUES (1, 1, N'GeneralAdmission', 0.00, '2026-10-01 10:00:00');
    PRINT '[PASS] Ticket.Price valid (0.00) accepted.';
END TRY
BEGIN CATCH
    PRINT '[FAIL] Ticket.Price valid (0.00) unexpectedly rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate)
    VALUES (1, 1, N'GeneralAdmission', -10.00, '2026-10-01 10:00:00');
    PRINT '[FAIL] Ticket.Price invalid (-10.00) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Ticket.Price invalid (-10.00) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   6. Ticket.EventID FOREIGN KEY -> Event.EventID
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate)
    VALUES (99999, 1, N'VIP', 100.00, '2026-10-01 10:00:00');
    PRINT '[FAIL] Ticket.EventID invalid (99999) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Ticket.EventID invalid (99999) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   7. Ticket.AttendeeID FOREIGN KEY -> Attendee.AttendeeID
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate)
    VALUES (1, 99999, N'VIP', 100.00, '2026-10-01 10:00:00');
    PRINT '[FAIL] Ticket.AttendeeID invalid (99999) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] Ticket.AttendeeID invalid (99999) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* ----------------------------------------------------------------------------
   8. VendorBooking.Cost CHECK (Cost >= 0) & FOREIGN KEYs
   ---------------------------------------------------------------------------- */
BEGIN TRY
    INSERT INTO dbo.VendorBooking (EventID, VendorID, BookingDate, Cost)
    VALUES (1, 1, '2026-11-15', 0.00);
    PRINT '[PASS] VendorBooking valid (EventID=1, VendorID=1, Cost=0.00) accepted.';
END TRY
BEGIN CATCH
    PRINT '[FAIL] VendorBooking valid row unexpectedly rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.VendorBooking (EventID, VendorID, BookingDate, Cost)
    VALUES (1, 1, '2026-11-16', -50.00);
    PRINT '[FAIL] VendorBooking.Cost invalid (-50.00) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] VendorBooking.Cost invalid (-50.00) rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.VendorBooking (EventID, VendorID, BookingDate, Cost)
    VALUES (99999, 1, '2026-11-16', 100.00);
    PRINT '[FAIL] VendorBooking.EventID invalid (99999) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] VendorBooking.EventID invalid (99999) rejected: ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO dbo.VendorBooking (EventID, VendorID, BookingDate, Cost)
    VALUES (1, 99999, '2026-11-16', 100.00);
    PRINT '[FAIL] VendorBooking.VendorID invalid (99999) unexpectedly accepted!';
END TRY
BEGIN CATCH
    PRINT '[PASS] VendorBooking.VendorID invalid (99999) rejected: ' + ERROR_MESSAGE();
END CATCH;

/* Roll back valid test rows so EventProDB keeps only clean seed data. */
ROLLBACK TRANSACTION;
GO

/* Note: Failed inserts can advance IDENTITY counters in SQL Server; that is
   normal SQL Server behavior and does not affect foreign keys or row counts. */
PRINT '';
PRINT '=== Verification Complete (test inserts rolled back) ===';
GO
