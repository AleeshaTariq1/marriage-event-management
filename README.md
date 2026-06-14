# Marriage Event Management System

Full-stack desktop application with C# Windows Forms GUI and SQL Server backend. Supports end-to-end CRUD management of events, vendors, and 200+ guest records.

## Tech Stack
C# · Windows Forms · SQL Server · Visual Studio · ADO.NET

## Features
- **Events** — Create, update, delete marriage events with date/venue
- **Guests** — Add/manage 200+ guest records, track RSVP status
- **Vendors** — Register caterers, decorators, photographers with contact info
- **Dashboard** — Overview of upcoming events and counts
- **Search & Filter** — Search guests by name, filter by RSVP status

## Database Schema

```sql
CREATE TABLE Events (
    EventID   INT PRIMARY KEY IDENTITY,
    EventName NVARCHAR(100),
    EventDate DATE,
    Venue     NVARCHAR(200),
    Budget    DECIMAL(10,2)
);

CREATE TABLE Guests (
    GuestID   INT PRIMARY KEY IDENTITY,
    EventID   INT FOREIGN KEY REFERENCES Events(EventID),
    Name      NVARCHAR(100),
    Phone     NVARCHAR(20),
    RSVP      NVARCHAR(10)   -- Confirmed / Pending / Declined
);

CREATE TABLE Vendors (
    VendorID  INT PRIMARY KEY IDENTITY,
    EventID   INT FOREIGN KEY REFERENCES Events(EventID),
    Name      NVARCHAR(100),
    Service   NVARCHAR(50),  -- Catering / Decor / Photography
    Contact   NVARCHAR(20),
    Cost      DECIMAL(10,2)
);
```

## Project Structure
```
MarriageEventManagement/
├── Forms/
│   ├── MainForm.cs          # Dashboard
│   ├── EventForm.cs         # Add/Edit Events
│   ├── GuestForm.cs         # Guest management
│   └── VendorForm.cs        # Vendor management
├── Database/
│   ├── DBConnection.cs      # SQL Server connection helper
│   └── schema.sql           # Database creation script
└── Models/
    ├── Event.cs
    ├── Guest.cs
    └── Vendor.cs
```

## How to Run
1. Open solution in Visual Studio
2. Run `Database/schema.sql` in SQL Server Management Studio
3. Update connection string in `DBConnection.cs`
4. Build and Run (F5)

---
*BS Artificial Intelligence — BIIT Rawalpindi · 2026*
