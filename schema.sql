-- Marriage Event Management System
-- Database Schema
-- Author: Aleesha Tariq | BIIT Rawalpindi

CREATE DATABASE MarriageEventDB;
GO
USE MarriageEventDB;
GO

CREATE TABLE Events (
    EventID   INT PRIMARY KEY IDENTITY(1,1),
    EventName NVARCHAR(100) NOT NULL,
    EventDate DATE          NOT NULL,
    Venue     NVARCHAR(200),
    Budget    DECIMAL(10,2) DEFAULT 0,
    CreatedAt DATETIME      DEFAULT GETDATE()
);

CREATE TABLE Guests (
    GuestID   INT PRIMARY KEY IDENTITY(1,1),
    EventID   INT NOT NULL FOREIGN KEY REFERENCES Events(EventID) ON DELETE CASCADE,
    Name      NVARCHAR(100) NOT NULL,
    Phone     NVARCHAR(20),
    Email     NVARCHAR(100),
    RSVP      NVARCHAR(10) CHECK (RSVP IN ('Confirmed','Pending','Declined')) DEFAULT 'Pending',
    TableNo   INT
);

CREATE TABLE Vendors (
    VendorID  INT PRIMARY KEY IDENTITY(1,1),
    EventID   INT NOT NULL FOREIGN KEY REFERENCES Events(EventID) ON DELETE CASCADE,
    Name      NVARCHAR(100) NOT NULL,
    Service   NVARCHAR(50)  CHECK (Service IN ('Catering','Decor','Photography','Music','Transport')),
    Contact   NVARCHAR(20),
    Cost      DECIMAL(10,2) DEFAULT 0
);

-- Sample Data
INSERT INTO Events (EventName, EventDate, Venue, Budget)
VALUES ('Ahmed & Sara Wedding', '2026-08-15', 'Pearl Continental Rawalpindi', 500000);

INSERT INTO Guests (EventID, Name, Phone, RSVP, TableNo)
VALUES (1, 'Dr. Khalid Ahmed',   '03001234567', 'Confirmed', 1),
       (1, 'Mrs. Nadia Iqbal',   '03111234567', 'Pending',   2),
       (1, 'Prof. Tariq Mehmood','03211234567', 'Confirmed', 1);

INSERT INTO Vendors (EventID, Name, Service, Contact, Cost)
VALUES (1, 'Monal Catering',   'Catering',     '03311234567', 150000),
       (1, 'Rose Decor Studio', 'Decor',        '03411234567',  80000),
       (1, 'SnapPro Photos',   'Photography',  '03511234567',  60000);
GO

-- Useful Queries
-- Get all confirmed guests for an event:
-- SELECT * FROM Guests WHERE EventID=1 AND RSVP='Confirmed';

-- Get total vendor cost for an event:
-- SELECT SUM(Cost) AS TotalCost FROM Vendors WHERE EventID=1;
