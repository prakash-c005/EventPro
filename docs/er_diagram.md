# EventProDB — Entity-Relationship Diagram

This ER diagram models the six entities and five many-to-one relationships required for **EventPro – Event Management Platform** (SQL Server schema: `EventProDB`).

```mermaid
erDiagram
    VENUE {
        int VenueID PK "IDENTITY(1,1)"
        nvarchar VenueName "nvarchar(100), NOT NULL"
        nvarchar City "nvarchar(50), NOT NULL"
        int Capacity "NOT NULL, CHECK (Capacity > 0)"
    }

    EVENT {
        int EventID PK "IDENTITY(1,1)"
        nvarchar EventName "nvarchar(150), NOT NULL"
        int VenueID FK "NOT NULL -> VENUE.VenueID"
        datetime2 EventDate "NOT NULL"
        int TicketsSold "NOT NULL, DEFAULT 0, CHECK (>= 0)"
        nvarchar Status "nvarchar(20), NOT NULL, DEFAULT 'Scheduled'"
    }

    ATTENDEE {
        int AttendeeID PK "IDENTITY(1,1)"
        nvarchar FirstName "nvarchar(50), NOT NULL"
        nvarchar LastName "nvarchar(50), NOT NULL"
        nvarchar Email UK "nvarchar(100), NOT NULL, UNIQUE"
    }

    TICKET {
        int TicketID PK "IDENTITY(1,1)"
        int EventID FK "NOT NULL -> EVENT.EventID"
        int AttendeeID FK "NOT NULL -> ATTENDEE.AttendeeID"
        nvarchar TicketType "nvarchar(30), NOT NULL"
        decimal Price "decimal(10,2), NOT NULL, CHECK (Price >= 0)"
        datetime2 PurchaseDate "NOT NULL"
    }

    VENDOR {
        int VendorID PK "IDENTITY(1,1)"
        nvarchar VendorName "nvarchar(100), NOT NULL"
        nvarchar ServiceType "nvarchar(50), NOT NULL"
    }

    VENDORBOOKING {
        int BookingID PK "IDENTITY(1,1)"
        int EventID FK "NOT NULL -> EVENT.EventID"
        int VendorID FK "NOT NULL -> VENDOR.VendorID"
        date BookingDate "NOT NULL"
        decimal Cost "decimal(10,2), NOT NULL, CHECK (Cost >= 0)"
    }

    VENUE ||--o{ EVENT : "hosts"
    EVENT ||--o{ TICKET : "sells"
    ATTENDEE ||--o{ TICKET : "purchases"
    EVENT ||--o{ VENDORBOOKING : "books"
    VENDOR ||--o{ VENDORBOOKING : "fulfills"
```

## Relationships Summary

| Relationship | Type | Foreign Key Implementation |
| --- | --- | --- |
| `Event` – `Venue` | Many-to-One | `Event.VenueID` references `Venue.VenueID` |
| `Ticket` – `Event` | Many-to-One | `Ticket.EventID` references `Event.EventID` |
| `Ticket` – `Attendee` | Many-to-One | `Ticket.AttendeeID` references `Attendee.AttendeeID` |
| `VendorBooking` – `Event` | Many-to-One | `VendorBooking.EventID` references `Event.EventID` |
| `VendorBooking` – `Vendor` | Many-to-One | `VendorBooking.VendorID` references `Vendor.VendorID` |

## Business Constraints Notes

- `Venue.Capacity > 0` is enforced at the database layer via `CHECK`.
- `Attendee.Email` uniqueness is enforced via `UNIQUE`.
- `Ticket.Price >= 0` and `VendorBooking.Cost >= 0` are enforced via `CHECK`.
- `Event.TicketsSold` defaults to `0` (`CHECK >= 0`) and `Event.Status` defaults to `'Scheduled'`.
- `Event.TicketsSold <= Venue.Capacity` and vendor same-day double-booking prevention are enforced in the domain/service layers (Sprint 2–4).
- Tip: GitHub and VS Code Markdown Preview render Mermaid diagrams automatically. If your trainer asks for a PNG/PDF export, paste the Mermaid block into `mermaid.live` or recreate it in SSMS Database Diagrams / draw.io.
