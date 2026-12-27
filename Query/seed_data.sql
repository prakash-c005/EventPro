/* ============================================================================
   EventPro - Sprint 1 (S1-T4)
   File:        seed_data.sql
   Database:    EventProDB (SQL Server)
   Description: Inserts deterministic sample data respecting all foreign keys
                and constraints:
                  - 10 Venues
                  - 12 Events (Completed, Scheduled, Cancelled, near-capacity,
                               and 1 loss-making event for profitability testing)
                  - 25 Attendees (unique emails, repeat attendees across events)
                  - 12 Vendors
                  - 20 VendorBookings (no same-day double-bookings, 1 zero-cost)
                  - 220 Tickets (>= 200 required; includes 2 complimentary $0)
                Finally syncs Event.TicketsSold from actual Ticket counts.
   Prerequisite: Run schema.sql first on a fresh EventProDB.
   ============================================================================ */

USE EventProDB;
GO

SET NOCOUNT ON;
GO

/* 1. Venue (10 rows) */
INSERT INTO dbo.Venue (VenueName, City, Capacity) VALUES
    (N'Grand Symphony Hall', N'Chennai', 25),
    (N'Skyline Convention Center', N'Bengaluru', 120),
    (N'Harborfront Amphitheatre', N'Mumbai', 80),
    (N'Greenfield Open Arena', N'Pune', 150),
    (N'Emerald Ballroom', N'Hyderabad', 40),
    (N'Civic Arts Theatre', N'Delhi', 60),
    (N'Lakeside Pavilion', N'Kochi', 50),
    (N'Summit Expo Hub', N'Noida', 200),
    (N'Heritage Courtyard', N'Jaipur', 30),
    (N'Metro Innovation Loft', N'Gurugram', 20);
GO

/* 2. Event (12 rows — TicketsSold starts at default 0 and is synced below) */
INSERT INTO dbo.Event (EventName, VenueID, EventDate, Status) VALUES
    (N'Chennai Indie Night', 1, '2026-01-18 19:00:00', N'Completed'),
    (N'Cloud & AI Summit 2026', 2, '2026-02-14 09:00:00', N'Completed'),
    (N'Harbor Jazz Sunset', 3, '2026-03-07 18:00:00', N'Completed'),
    (N'Spring Food & Music Fest', 4, '2026-03-22 12:00:00', N'Completed'),
    (N'Startup Founders Gala', 5, '2026-04-10 19:30:00', N'Completed'),
    (N'National Design Forum', 6, '2026-05-09 10:00:00', N'Scheduled'),
    (N'Monsoon Acoustic Evening', 7, '2026-06-20 18:30:00', N'Cancelled'),
    (N'TechExpo India 2026', 8, '2026-07-15 09:30:00', N'Scheduled'),
    (N'Royal Folk Showcase', 9, '2026-08-08 17:00:00', N'Scheduled'),
    (N'AI Builders Workshop', 10, '2026-09-12 10:00:00', N'Scheduled'),
    (N'Autumn Rock Revival', 1, '2026-10-24 19:00:00', N'Scheduled'),
    (N'Winter Charity Concert', 5, '2026-12-05 18:00:00', N'Scheduled');
GO

/* 3. Attendee (25 rows) */
INSERT INTO dbo.Attendee (FirstName, LastName, Email) VALUES
    (N'Aarav', N'Menon', N'aarav.menon@example.com'),
    (N'Diya', N'Kapoor', N'diya.kapoor@example.com'),
    (N'Rohan', N'Iyer', N'rohan.iyer@example.com'),
    (N'Ananya', N'Sharma', N'ananya.sharma@example.com'),
    (N'Vikram', N'Nair', N'vikram.nair@example.com'),
    (N'Meera', N'Reddy', N'meera.reddy@example.com'),
    (N'Karthik', N'Rao', N'karthik.rao@example.com'),
    (N'Sneha', N'Patel', N'sneha.patel@example.com'),
    (N'Arjun', N'Das', N'arjun.das@example.com'),
    (N'Priya', N'Joshi', N'priya.joshi@example.com'),
    (N'Siddharth', N'Verma', N'siddharth.verma@example.com'),
    (N'Neha', N'Kulkarni', N'neha.kulkarni@example.com'),
    (N'Rahul', N'Bose', N'rahul.bose@example.com'),
    (N'Ishita', N'Gupta', N'ishita.gupta@example.com'),
    (N'Dev', N'Malhotra', N'dev.malhotra@example.com'),
    (N'Kavya', N'Subramanian', N'kavya.subramanian@example.com'),
    (N'Nikhil', N'Bhat', N'nikhil.bhat@example.com'),
    (N'Pooja', N'Chopra', N'pooja.chopra@example.com'),
    (N'Aditya', N'Mehta', N'aditya.mehta@example.com'),
    (N'Riya', N'Sinha', N'riya.sinha@example.com'),
    (N'Varun', N'Pillai', N'varun.pillai@example.com'),
    (N'Tanvi', N'Desai', N'tanvi.desai@example.com'),
    (N'Manish', N'Tiwari', N'manish.tiwari@example.com'),
    (N'Shruti', N'Banerjee', N'shruti.banerjee@example.com'),
    (N'Kunal', N'Sengupta', N'kunal.sengupta@example.com');
GO

/* 4. Vendor (12 rows) */
INSERT INTO dbo.Vendor (VendorName, ServiceType) VALUES
    (N'SonicWave Audio', N'Audio'),
    (N'Lumina Stage Lights', N'Lighting'),
    (N'SpiceRoute Catering', N'Catering'),
    (N'IronShield Security', N'Security'),
    (N'Apex Stage Builders', N'Staging'),
    (N'ShutterCraft Media', N'Photography'),
    (N'SwiftGate Logistics', N'Logistics'),
    (N'PixelFlow AV', N'Audio-Visual'),
    (N'BloomDecor Events', N'Decor'),
    (N'Pulse Medical Crew', N'First Aid'),
    (N'Velvet Hospitality', N'Catering'),
    (N'EcoClean Crew', N'Sanitation');
GO

/* 5. VendorBooking (20 rows — no same-day vendor double-bookings) */
INSERT INTO dbo.VendorBooking (EventID, VendorID, BookingDate, Cost) VALUES
    (1, 1, '2026-01-18', 350.00),
    (1, 2, '2026-01-18', 220.00),
    (2, 8, '2026-02-14', 950.00),
    (2, 3, '2026-02-14', 1100.00),
    (2, 4, '2026-02-14', 400.00),
    (3, 1, '2026-03-07', 450.00),
    (3, 6, '2026-03-07', 280.00),
    (4, 3, '2026-03-22', 620.00),
    (4, 5, '2026-03-22', 500.00),
    (4, 12, '2026-03-22', 180.00),
    (5, 11, '2026-04-10', 3500.00),
    (5, 9, '2026-04-10', 2200.00),
    (6, 8, '2026-05-09', 600.00),
    (7, 1, '2026-06-20', 300.00),
    (8, 5, '2026-07-15', 850.00),
    (8, 4, '2026-07-15', 500.00),
    (8, 10, '2026-07-15', 250.00),
    (9, 2, '2026-08-08', 290.00),
    (10, 7, '2026-09-12', 420.00),
    (12, 6, '2026-12-05', 0.00);
GO

/* 6. Ticket (220 rows — grouped by event; includes 2 zero-price charity tickets) */
INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate) VALUES
    (1, 2, N'VIP', 110.00, '2025-12-01 09:00:00'),
    (1, 6, N'GeneralAdmission', 55.00, '2026-01-02 10:07:00'),
    (1, 9, N'GeneralAdmission', 55.00, '2025-12-03 11:14:00'),
    (1, 3, N'GeneralAdmission', 55.00, '2026-01-04 12:21:00'),
    (1, 15, N'VIP', 110.00, '2025-12-05 13:28:00'),
    (1, 18, N'GeneralAdmission', 55.00, '2026-01-06 14:35:00'),
    (1, 4, N'GeneralAdmission', 55.00, '2025-12-07 15:42:00'),
    (1, 24, N'GeneralAdmission', 55.00, '2026-01-08 16:49:00'),
    (1, 2, N'VIP', 110.00, '2025-12-09 17:56:00'),
    (1, 5, N'GeneralAdmission', 55.00, '2026-01-10 18:03:00'),
    (1, 8, N'GeneralAdmission', 55.00, '2025-12-11 09:10:00'),
    (1, 11, N'GeneralAdmission', 55.00, '2026-01-12 10:17:00'),
    (1, 6, N'VIP', 110.00, '2025-12-13 11:24:00'),
    (1, 17, N'GeneralAdmission', 55.00, '2026-01-14 12:31:00'),
    (1, 20, N'GeneralAdmission', 55.00, '2025-12-15 13:38:00'),
    (1, 7, N'GeneralAdmission', 55.00, '2026-01-16 14:45:00'),
    (1, 1, N'VIP', 110.00, '2025-12-17 15:52:00'),
    (1, 4, N'GeneralAdmission', 55.00, '2026-01-18 16:59:00'),
    (1, 8, N'GeneralAdmission', 55.00, '2025-12-19 17:06:00'),
    (1, 10, N'GeneralAdmission', 55.00, '2026-01-20 18:13:00'),
    (1, 13, N'VIP', 110.00, '2025-12-21 09:20:00'),
    (1, 1, N'GeneralAdmission', 55.00, '2026-01-22 10:27:00'),
    (1, 19, N'GeneralAdmission', 55.00, '2025-12-23 11:34:00'),
    (1, 22, N'GeneralAdmission', 55.00, '2026-01-24 12:41:00'),
    (2, 3, N'VIP', 240.00, '2026-01-01 09:00:00'),
    (2, 8, N'GeneralAdmission', 120.00, '2026-02-02 10:07:00'),
    (2, 11, N'GeneralAdmission', 120.00, '2026-01-03 11:14:00'),
    (2, 4, N'GeneralAdmission', 120.00, '2026-02-04 12:21:00'),
    (2, 17, N'VIP', 240.00, '2026-01-05 13:28:00'),
    (2, 20, N'GeneralAdmission', 120.00, '2026-02-06 14:35:00'),
    (2, 5, N'GeneralAdmission', 120.00, '2026-01-07 15:42:00'),
    (2, 1, N'GeneralAdmission', 120.00, '2026-02-08 16:49:00'),
    (2, 4, N'VIP', 240.00, '2026-01-09 17:56:00'),
    (2, 6, N'GeneralAdmission', 120.00, '2026-02-10 18:03:00'),
    (2, 10, N'GeneralAdmission', 120.00, '2026-01-11 09:10:00'),
    (2, 13, N'GeneralAdmission', 120.00, '2026-02-12 10:17:00'),
    (2, 7, N'VIP', 240.00, '2026-01-13 11:24:00'),
    (2, 19, N'GeneralAdmission', 120.00, '2026-02-14 12:31:00'),
    (2, 22, N'GeneralAdmission', 120.00, '2026-01-15 13:38:00'),
    (2, 8, N'GeneralAdmission', 120.00, '2026-02-16 14:45:00'),
    (2, 3, N'VIP', 240.00, '2026-01-17 15:52:00'),
    (2, 6, N'GeneralAdmission', 120.00, '2026-02-18 16:59:00'),
    (2, 1, N'GeneralAdmission', 120.00, '2026-01-19 17:06:00'),
    (2, 12, N'GeneralAdmission', 120.00, '2026-02-20 18:13:00'),
    (2, 15, N'VIP', 240.00, '2026-01-21 09:20:00'),
    (2, 2, N'GeneralAdmission', 120.00, '2026-02-22 10:27:00'),
    (2, 21, N'GeneralAdmission', 120.00, '2026-01-23 11:34:00'),
    (2, 24, N'GeneralAdmission', 120.00, '2026-02-24 12:41:00'),
    (2, 3, N'VIP', 240.00, '2026-01-25 13:48:00'),
    (2, 5, N'GeneralAdmission', 120.00, '2026-02-26 14:55:00'),
    (2, 8, N'GeneralAdmission', 120.00, '2026-01-01 15:02:00'),
    (2, 4, N'GeneralAdmission', 120.00, '2026-02-02 16:09:00'),
    (2, 14, N'VIP', 240.00, '2026-01-03 17:16:00'),
    (2, 17, N'GeneralAdmission', 120.00, '2026-02-04 18:23:00'),
    (3, 4, N'VIP', 130.00, '2026-02-01 09:00:00');

INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate) VALUES
    (3, 10, N'GeneralAdmission', 65.00, '2026-03-02 10:07:00'),
    (3, 13, N'GeneralAdmission', 65.00, '2026-02-03 11:14:00'),
    (3, 5, N'GeneralAdmission', 65.00, '2026-03-04 12:21:00'),
    (3, 19, N'VIP', 130.00, '2026-02-05 13:28:00'),
    (3, 22, N'GeneralAdmission', 65.00, '2026-03-06 14:35:00'),
    (3, 6, N'GeneralAdmission', 65.00, '2026-02-07 15:42:00'),
    (3, 3, N'GeneralAdmission', 65.00, '2026-03-08 16:49:00'),
    (3, 6, N'VIP', 130.00, '2026-02-09 17:56:00'),
    (3, 7, N'GeneralAdmission', 65.00, '2026-03-10 18:03:00'),
    (3, 12, N'GeneralAdmission', 65.00, '2026-02-11 09:10:00'),
    (3, 15, N'GeneralAdmission', 65.00, '2026-03-12 10:17:00'),
    (3, 8, N'VIP', 130.00, '2026-02-13 11:24:00'),
    (3, 21, N'GeneralAdmission', 65.00, '2026-03-14 12:31:00'),
    (3, 24, N'GeneralAdmission', 65.00, '2026-02-15 13:38:00'),
    (3, 1, N'GeneralAdmission', 65.00, '2026-03-16 14:45:00'),
    (3, 5, N'VIP', 130.00, '2026-02-17 15:52:00'),
    (3, 8, N'GeneralAdmission', 65.00, '2026-03-18 16:59:00'),
    (3, 2, N'GeneralAdmission', 65.00, '2026-02-19 17:06:00'),
    (3, 14, N'GeneralAdmission', 65.00, '2026-03-20 18:13:00'),
    (4, 5, N'VIP', 95.00, '2026-02-01 09:00:00'),
    (4, 12, N'GeneralAdmission', 45.00, '2026-03-02 10:07:00'),
    (4, 15, N'GeneralAdmission', 45.00, '2026-02-03 11:14:00'),
    (4, 6, N'GeneralAdmission', 45.00, '2026-03-04 12:21:00'),
    (4, 21, N'VIP', 95.00, '2026-02-05 13:28:00'),
    (4, 24, N'GeneralAdmission', 45.00, '2026-03-06 14:35:00'),
    (4, 7, N'GeneralAdmission', 45.00, '2026-02-07 15:42:00'),
    (4, 5, N'GeneralAdmission', 45.00, '2026-03-08 16:49:00'),
    (4, 8, N'VIP', 95.00, '2026-02-09 17:56:00'),
    (4, 8, N'GeneralAdmission', 45.00, '2026-03-10 18:03:00'),
    (4, 14, N'GeneralAdmission', 45.00, '2026-02-11 09:10:00'),
    (4, 17, N'GeneralAdmission', 45.00, '2026-03-12 10:17:00'),
    (4, 1, N'VIP', 95.00, '2026-02-13 11:24:00'),
    (4, 23, N'GeneralAdmission', 45.00, '2026-03-14 12:31:00'),
    (4, 1, N'GeneralAdmission', 45.00, '2026-02-15 13:38:00'),
    (4, 2, N'GeneralAdmission', 45.00, '2026-03-16 14:45:00'),
    (4, 7, N'VIP', 95.00, '2026-02-17 15:52:00'),
    (4, 10, N'GeneralAdmission', 45.00, '2026-03-18 16:59:00'),
    (4, 3, N'GeneralAdmission', 45.00, '2026-02-19 17:06:00'),
    (4, 16, N'GeneralAdmission', 45.00, '2026-03-20 18:13:00'),
    (4, 19, N'VIP', 95.00, '2026-02-21 09:20:00'),
    (4, 4, N'GeneralAdmission', 45.00, '2026-03-22 10:27:00'),
    (4, 25, N'GeneralAdmission', 45.00, '2026-02-23 11:34:00'),
    (4, 3, N'GeneralAdmission', 45.00, '2026-03-24 12:41:00'),
    (4, 5, N'VIP', 95.00, '2026-02-25 13:48:00'),
    (5, 6, N'VIP', 150.00, '2026-03-01 09:00:00'),
    (5, 14, N'GeneralAdmission', 80.00, '2026-04-02 10:07:00'),
    (5, 17, N'GeneralAdmission', 80.00, '2026-03-03 11:14:00'),
    (5, 7, N'GeneralAdmission', 80.00, '2026-04-04 12:21:00'),
    (5, 23, N'VIP', 150.00, '2026-03-05 13:28:00'),
    (5, 1, N'GeneralAdmission', 80.00, '2026-04-06 14:35:00'),
    (5, 8, N'GeneralAdmission', 80.00, '2026-03-07 15:42:00'),
    (5, 7, N'GeneralAdmission', 80.00, '2026-04-08 16:49:00'),
    (5, 10, N'VIP', 150.00, '2026-03-09 17:56:00'),
    (5, 1, N'GeneralAdmission', 80.00, '2026-04-10 18:03:00'),
    (5, 16, N'GeneralAdmission', 80.00, '2026-03-11 09:10:00');

INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate) VALUES
    (5, 19, N'GeneralAdmission', 80.00, '2026-04-12 10:17:00'),
    (6, 7, N'VIP', 160.00, '2026-04-01 09:00:00'),
    (6, 16, N'GeneralAdmission', 75.00, '2026-05-02 10:07:00'),
    (6, 19, N'GeneralAdmission', 75.00, '2026-04-03 11:14:00'),
    (6, 8, N'GeneralAdmission', 75.00, '2026-05-04 12:21:00'),
    (6, 25, N'VIP', 160.00, '2026-04-05 13:28:00'),
    (6, 3, N'GeneralAdmission', 75.00, '2026-05-06 14:35:00'),
    (6, 1, N'GeneralAdmission', 75.00, '2026-04-07 15:42:00'),
    (6, 9, N'GeneralAdmission', 75.00, '2026-05-08 16:49:00'),
    (6, 12, N'VIP', 160.00, '2026-04-09 17:56:00'),
    (6, 2, N'GeneralAdmission', 75.00, '2026-05-10 18:03:00'),
    (6, 18, N'GeneralAdmission', 75.00, '2026-04-11 09:10:00'),
    (6, 21, N'GeneralAdmission', 75.00, '2026-05-12 10:17:00'),
    (6, 3, N'VIP', 160.00, '2026-04-13 11:24:00'),
    (6, 2, N'GeneralAdmission', 75.00, '2026-05-14 12:31:00'),
    (6, 5, N'GeneralAdmission', 75.00, '2026-04-15 13:38:00'),
    (6, 4, N'GeneralAdmission', 75.00, '2026-05-16 14:45:00'),
    (6, 11, N'VIP', 160.00, '2026-04-17 15:52:00'),
    (6, 14, N'GeneralAdmission', 75.00, '2026-05-18 16:59:00'),
    (6, 5, N'GeneralAdmission', 75.00, '2026-04-19 17:06:00'),
    (6, 20, N'GeneralAdmission', 75.00, '2026-05-20 18:13:00'),
    (7, 8, N'VIP', 85.00, '2026-05-01 09:00:00'),
    (7, 18, N'GeneralAdmission', 40.00, '2026-06-02 10:07:00'),
    (7, 21, N'GeneralAdmission', 40.00, '2026-05-03 11:14:00'),
    (7, 1, N'GeneralAdmission', 40.00, '2026-06-04 12:21:00'),
    (7, 2, N'VIP', 85.00, '2026-05-05 13:28:00'),
    (7, 5, N'GeneralAdmission', 40.00, '2026-06-06 14:35:00'),
    (7, 2, N'GeneralAdmission', 40.00, '2026-05-07 15:42:00'),
    (7, 11, N'GeneralAdmission', 40.00, '2026-06-08 16:49:00'),
    (7, 14, N'VIP', 85.00, '2026-05-09 17:56:00'),
    (7, 3, N'GeneralAdmission', 40.00, '2026-06-10 18:03:00'),
    (8, 1, N'VIP', 195.00, '2026-06-01 09:00:00'),
    (8, 20, N'GeneralAdmission', 90.00, '2026-07-02 10:07:00'),
    (8, 23, N'GeneralAdmission', 90.00, '2026-06-03 11:14:00'),
    (8, 2, N'GeneralAdmission', 90.00, '2026-07-04 12:21:00'),
    (8, 4, N'VIP', 195.00, '2026-06-05 13:28:00'),
    (8, 7, N'GeneralAdmission', 90.00, '2026-07-06 14:35:00'),
    (8, 3, N'GeneralAdmission', 90.00, '2026-06-07 15:42:00'),
    (8, 13, N'GeneralAdmission', 90.00, '2026-07-08 16:49:00'),
    (8, 16, N'VIP', 195.00, '2026-06-09 17:56:00'),
    (8, 4, N'GeneralAdmission', 90.00, '2026-07-10 18:03:00'),
    (8, 22, N'GeneralAdmission', 90.00, '2026-06-11 09:10:00'),
    (8, 25, N'GeneralAdmission', 90.00, '2026-07-12 10:17:00'),
    (8, 5, N'VIP', 195.00, '2026-06-13 11:24:00'),
    (8, 6, N'GeneralAdmission', 90.00, '2026-07-14 12:31:00'),
    (8, 9, N'GeneralAdmission', 90.00, '2026-06-15 13:38:00'),
    (8, 6, N'GeneralAdmission', 90.00, '2026-07-16 14:45:00'),
    (8, 15, N'VIP', 195.00, '2026-06-17 15:52:00'),
    (8, 18, N'GeneralAdmission', 90.00, '2026-07-18 16:59:00'),
    (8, 7, N'GeneralAdmission', 90.00, '2026-06-19 17:06:00'),
    (8, 24, N'GeneralAdmission', 90.00, '2026-07-20 18:13:00'),
    (8, 2, N'VIP', 195.00, '2026-06-21 09:20:00'),
    (8, 8, N'GeneralAdmission', 90.00, '2026-07-22 10:27:00'),
    (8, 8, N'GeneralAdmission', 90.00, '2026-06-23 11:34:00'),
    (8, 11, N'GeneralAdmission', 90.00, '2026-07-24 12:41:00');

INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate) VALUES
    (8, 1, N'VIP', 195.00, '2026-06-25 13:48:00'),
    (8, 17, N'GeneralAdmission', 90.00, '2026-07-26 14:55:00'),
    (8, 20, N'GeneralAdmission', 90.00, '2026-06-01 15:02:00'),
    (8, 2, N'GeneralAdmission', 90.00, '2026-07-02 16:09:00'),
    (9, 2, N'VIP', 105.00, '2026-07-01 09:00:00'),
    (9, 22, N'GeneralAdmission', 50.00, '2026-08-02 10:07:00'),
    (9, 25, N'GeneralAdmission', 50.00, '2026-07-03 11:14:00'),
    (9, 3, N'GeneralAdmission', 50.00, '2026-08-04 12:21:00'),
    (9, 6, N'VIP', 105.00, '2026-07-05 13:28:00'),
    (9, 9, N'GeneralAdmission', 50.00, '2026-08-06 14:35:00'),
    (9, 4, N'GeneralAdmission', 50.00, '2026-07-07 15:42:00'),
    (9, 15, N'GeneralAdmission', 50.00, '2026-08-08 16:49:00'),
    (9, 18, N'VIP', 105.00, '2026-07-09 17:56:00'),
    (9, 5, N'GeneralAdmission', 50.00, '2026-08-10 18:03:00'),
    (9, 24, N'GeneralAdmission', 50.00, '2026-07-11 09:10:00'),
    (9, 2, N'GeneralAdmission', 50.00, '2026-08-12 10:17:00'),
    (9, 6, N'VIP', 105.00, '2026-07-13 11:24:00'),
    (9, 8, N'GeneralAdmission', 50.00, '2026-08-14 12:31:00'),
    (9, 11, N'GeneralAdmission', 50.00, '2026-07-15 13:38:00'),
    (9, 7, N'GeneralAdmission', 50.00, '2026-08-16 14:45:00'),
    (9, 17, N'VIP', 105.00, '2026-07-17 15:52:00'),
    (9, 20, N'GeneralAdmission', 50.00, '2026-08-18 16:59:00'),
    (10, 3, N'VIP', 210.00, '2026-08-01 09:00:00'),
    (10, 24, N'GeneralAdmission', 110.00, '2026-09-02 10:07:00'),
    (10, 2, N'GeneralAdmission', 110.00, '2026-08-03 11:14:00'),
    (10, 4, N'GeneralAdmission', 110.00, '2026-09-04 12:21:00'),
    (10, 8, N'VIP', 210.00, '2026-08-05 13:28:00'),
    (10, 11, N'GeneralAdmission', 110.00, '2026-09-06 14:35:00'),
    (10, 5, N'GeneralAdmission', 110.00, '2026-08-07 15:42:00'),
    (10, 17, N'GeneralAdmission', 110.00, '2026-09-08 16:49:00'),
    (10, 20, N'VIP', 210.00, '2026-08-09 17:56:00'),
    (10, 6, N'GeneralAdmission', 110.00, '2026-09-10 18:03:00'),
    (10, 1, N'GeneralAdmission', 110.00, '2026-08-11 09:10:00'),
    (10, 4, N'GeneralAdmission', 110.00, '2026-09-12 10:17:00'),
    (10, 7, N'VIP', 210.00, '2026-08-13 11:24:00'),
    (10, 10, N'GeneralAdmission', 110.00, '2026-09-14 12:31:00'),
    (10, 13, N'GeneralAdmission', 110.00, '2026-08-15 13:38:00'),
    (10, 8, N'GeneralAdmission', 110.00, '2026-09-16 14:45:00'),
    (10, 19, N'VIP', 210.00, '2026-08-17 15:52:00'),
    (10, 22, N'GeneralAdmission', 110.00, '2026-09-18 16:59:00'),
    (10, 1, N'GeneralAdmission', 110.00, '2026-08-19 17:06:00'),
    (11, 4, N'VIP', 125.00, '2026-09-01 09:00:00'),
    (11, 1, N'GeneralAdmission', 60.00, '2026-10-02 10:07:00'),
    (11, 4, N'GeneralAdmission', 60.00, '2026-09-03 11:14:00'),
    (11, 5, N'GeneralAdmission', 60.00, '2026-10-04 12:21:00'),
    (11, 10, N'VIP', 125.00, '2026-09-05 13:28:00'),
    (11, 13, N'GeneralAdmission', 60.00, '2026-10-06 14:35:00'),
    (11, 6, N'GeneralAdmission', 60.00, '2026-09-07 15:42:00'),
    (11, 19, N'GeneralAdmission', 60.00, '2026-10-08 16:49:00'),
    (11, 22, N'VIP', 125.00, '2026-09-09 17:56:00'),
    (11, 7, N'GeneralAdmission', 60.00, '2026-10-10 18:03:00'),
    (12, 5, N'GeneralAdmission', 0.00, '2026-11-01 09:00:00'),
    (12, 3, N'GeneralAdmission', 0.00, '2026-12-02 10:07:00'),
    (12, 6, N'GeneralAdmission', 30.00, '2026-11-03 11:14:00'),
    (12, 6, N'GeneralAdmission', 30.00, '2026-12-04 12:21:00');

GO

/* Sync Event.TicketsSold with actual COUNT(*) from dbo.Ticket */
UPDATE e
SET e.TicketsSold = ISNULL(t.Cnt, 0)
FROM dbo.Event e
LEFT JOIN (
    SELECT EventID, COUNT(*) AS Cnt
    FROM dbo.Ticket
    GROUP BY EventID
) t ON e.EventID = t.EventID;
GO

/* Row-count verification summary */
SELECT 'Venue' AS TableName, COUNT(*) AS TotalRows FROM dbo.Venue
UNION ALL SELECT 'Event', COUNT(*) FROM dbo.Event
UNION ALL SELECT 'Attendee', COUNT(*) FROM dbo.Attendee
UNION ALL SELECT 'Vendor', COUNT(*) FROM dbo.Vendor
UNION ALL SELECT 'VendorBooking', COUNT(*) FROM dbo.VendorBooking
UNION ALL SELECT 'Ticket', COUNT(*) FROM dbo.Ticket;
GO

/* Capacity check: confirm zero events exceed their venue's capacity */
SELECT
    e.EventID,
    e.EventName,
    e.TicketsSold,
    v.Capacity,
    CAST(e.TicketsSold * 100.0 / v.Capacity AS DECIMAL(5,2)) AS OccupancyPct,
    e.Status
FROM dbo.Event e
INNER JOIN dbo.Venue v ON e.VenueID = v.VenueID
ORDER BY e.EventID;
GO
