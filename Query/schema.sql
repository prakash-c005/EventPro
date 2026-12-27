/* ============================================================================
   EventPro - Sprint 1 (S1-T3)
   File:        schema.sql
   Database:    EventProDB (SQL Server)
   Description: Creates EventProDB and all 6 normalized tables with primary keys,
                foreign keys, UNIQUE, CHECK, and DEFAULT constraints matching
                Section 3.3 of the EventPro Case Study specification.
   ============================================================================ */

IF DB_ID(N'EventProDB') IS NULL
BEGIN
    CREATE DATABASE EventProDB;
END
GO

USE EventProDB;
GO

/* Drop existing tables in reverse foreign-key dependency order so this script
   can be re-run cleanly during development and Sprint 1 review. */
DROP TABLE IF EXISTS dbo.VendorBooking;
DROP TABLE IF EXISTS dbo.Ticket;
DROP TABLE IF EXISTS dbo.Event;
DROP TABLE IF EXISTS dbo.Attendee;
DROP TABLE IF EXISTS dbo.Vendor;
DROP TABLE IF EXISTS dbo.Venue;
GO

/* 1. Venue table */
CREATE TABLE dbo.Venue (
    VenueID    INT IDENTITY(1,1) NOT NULL,
    VenueName  NVARCHAR(100)     NOT NULL,
    City       NVARCHAR(50)      NOT NULL,
    Capacity   INT               NOT NULL,
    CONSTRAINT PK_Venue PRIMARY KEY (VenueID),
    CONSTRAINT CK_Venue_Capacity CHECK (Capacity > 0)
);
GO

/* 2. Event table */
CREATE TABLE dbo.Event (
    EventID      INT IDENTITY(1,1) NOT NULL,
    EventName    NVARCHAR(150)     NOT NULL,
    VenueID      INT               NOT NULL,
    EventDate    DATETIME2         NOT NULL,
    TicketsSold  INT               NOT NULL CONSTRAINT DF_Event_TicketsSold DEFAULT (0),
    Status       NVARCHAR(20)      NOT NULL CONSTRAINT DF_Event_Status DEFAULT (N'Scheduled'),
    CONSTRAINT PK_Event PRIMARY KEY (EventID),
    CONSTRAINT FK_Event_Venue FOREIGN KEY (VenueID) REFERENCES dbo.Venue (VenueID),
    CONSTRAINT CK_Event_TicketsSold CHECK (TicketsSold >= 0)
);
GO

/* 3. Attendee table */
CREATE TABLE dbo.Attendee (
    AttendeeID  INT IDENTITY(1,1) NOT NULL,
    FirstName   NVARCHAR(50)      NOT NULL,
    LastName    NVARCHAR(50)      NOT NULL,
    Email       NVARCHAR(100)     NOT NULL,
    CONSTRAINT PK_Attendee PRIMARY KEY (AttendeeID),
    CONSTRAINT UQ_Attendee_Email UNIQUE (Email)
);
GO

/* 4. Ticket table */
CREATE TABLE dbo.Ticket (
    TicketID      INT IDENTITY(1,1) NOT NULL,
    EventID       INT               NOT NULL,
    AttendeeID    INT               NOT NULL,
    TicketType    NVARCHAR(30)      NOT NULL,
    Price         DECIMAL(10,2)     NOT NULL,
    PurchaseDate  DATETIME2         NOT NULL,
    CONSTRAINT PK_Ticket PRIMARY KEY (TicketID),
    CONSTRAINT FK_Ticket_Event FOREIGN KEY (EventID) REFERENCES dbo.Event (EventID),
    CONSTRAINT FK_Ticket_Attendee FOREIGN KEY (AttendeeID) REFERENCES dbo.Attendee (AttendeeID),
    CONSTRAINT CK_Ticket_Price CHECK (Price >= 0)
);
GO

/* 5. Vendor table */
CREATE TABLE dbo.Vendor (
    VendorID     INT IDENTITY(1,1) NOT NULL,
    VendorName   NVARCHAR(100)     NOT NULL,
    ServiceType  NVARCHAR(50)      NOT NULL,
    CONSTRAINT PK_Vendor PRIMARY KEY (VendorID)
);
GO

/* 6. VendorBooking table
   Note: CK_VendorBooking_Cost enforces Section 4.1's non-negative cost rule
   at the database layer as well. */
CREATE TABLE dbo.VendorBooking (
    BookingID    INT IDENTITY(1,1) NOT NULL,
    EventID      INT               NOT NULL,
    VendorID     INT               NOT NULL,
    BookingDate  DATE              NOT NULL,
    Cost         DECIMAL(10,2)     NOT NULL,
    CONSTRAINT PK_VendorBooking PRIMARY KEY (BookingID),
    CONSTRAINT FK_VendorBooking_Event FOREIGN KEY (EventID) REFERENCES dbo.Event (EventID),
    CONSTRAINT FK_VendorBooking_Vendor FOREIGN KEY (VendorID) REFERENCES dbo.Vendor (VendorID),
    CONSTRAINT CK_VendorBooking_Cost CHECK (Cost >= 0)
);
GO

/* Helpful quick-check output confirming all 6 tables exist. */
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO
