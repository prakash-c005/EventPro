/* ============================================================================
   EventPro - Sprint 1 (S1-T4)
   File:        seed_data.sql
   Database:    EventProDB 
    ============================================================================ */

USE EventProDB;
GO

SET NOCOUNT ON;
GO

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

INSERT INTO dbo.Event (EventName, VenueID, EventDate, TicketsSold, Status) VALUES
    (N'Chennai Indie Night', 1, '2026-01-18 19:00:00', 1, N'Completed'),
    (N'Cloud & AI Summit 2026', 2, '2026-02-14 09:00:00', 1, N'Completed'),
    (N'Harbor Jazz Sunset', 3, '2026-03-07 18:00:00', 1, N'Completed'),
    (N'Spring Food & Music Fest', 4, '2026-03-22 12:00:00', 1, N'Completed'),
    (N'Startup Founders Gala', 5, '2026-04-10 19:30:00', 1, N'Completed'),
    (N'National Design Forum', 6, '2026-05-09 10:00:00', 1, N'Scheduled'),
    (N'Monsoon Acoustic Evening', 7, '2026-06-20 18:30:00', 1, N'Cancelled'),
    (N'TechExpo India 2026', 8, '2026-07-15 09:30:00', 1, N'Scheduled'),
    (N'Royal Folk Showcase', 9, '2026-08-08 17:00:00', 1, N'Scheduled'),
    (N'AI Builders Workshop', 10, '2026-09-12 10:00:00', 1, N'Scheduled');
GO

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
    (N'Priya', N'Joshi', N'priya.joshi@example.com');
GO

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
    (N'Pulse Medical Crew', N'First Aid');
GO

INSERT INTO dbo.VendorBooking (EventID, VendorID, BookingDate, Cost) VALUES
    (1, 1, '2026-01-18', 100.00),
    (2, 8, '2026-02-14', 200.00),
    (3, 1, '2026-03-07', 120.00),
    (4, 3, '2026-03-22', 80.00),
    (5, 9, '2026-04-10', 1500.00),
    (6, 8, '2026-05-09', 90.00),
    (7, 1, '2026-06-20', 75.00),
    (8, 4, '2026-07-15', 110.00),
    (9, 2, '2026-08-08', 60.00),
    (10, 6, '2026-09-12', 0.00);
GO

INSERT INTO dbo.Ticket (EventID, AttendeeID, TicketType, Price, PurchaseDate) VALUES
    (1, 1, N'VIP', 110.00, '2025-12-15 10:00:00'),
    (2, 2, N'VIP', 240.00, '2026-01-20 11:30:00'),
    (3, 1, N'GeneralAdmission', 65.00, '2026-02-22 14:15:00'),
    (4, 3, N'GeneralAdmission', 45.00, '2026-03-10 09:45:00'),
    (5, 4, N'VIP', 150.00, '2026-03-28 16:00:00'),
    (6, 5, N'GeneralAdmission', 75.00, '2026-04-18 12:20:00'),
    (7, 1, N'VIP', 85.00, '2026-05-25 18:10:00'),
    (8, 6, N'VIP', 195.00, '2026-06-29 13:05:00'),
    (9, 7, N'GeneralAdmission', 50.00, '2026-07-19 15:40:00'),
    (10, 8, N'GeneralAdmission', 0.00, '2026-08-30 10:50:00');
GO

SELECT * FROM dbo.Venue;
SELECT * FROM dbo.Event;
SELECT * FROM dbo.Attendee;
SELECT * FROM dbo.Vendor;
SELECT * FROM dbo.VendorBooking;
SELECT * FROM dbo.Ticket;
GO
