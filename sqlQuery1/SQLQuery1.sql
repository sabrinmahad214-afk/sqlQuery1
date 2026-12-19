CREATE DATABASE CourierParcelDB;
GO

USE CourierParcelDB;
GO

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    UserRole VARCHAR(30) NOT NULL
);

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Address VARCHAR(200),
    Email VARCHAR(100)
);

CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    Location VARCHAR(200) NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE Couriers (
    CourierID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Address VARCHAR(200)
);

CREATE TABLE Shipments (
    ShipmentID INT IDENTITY(1,1) PRIMARY KEY,
    TrackingNumber VARCHAR(50) NOT NULL UNIQUE,

    SenderID INT NOT NULL,
    ReceiverID INT NOT NULL,

    OriginBranchID INT NOT NULL,
    DestinationBranchID INT NOT NULL,

    Description VARCHAR(255),
    Weight DECIMAL(10,2),

    ShipmentDate DATETIME DEFAULT GETDATE(),
    ExpectedDeliveryDate DATETIME,

    CurrentStatus VARCHAR(50) NOT NULL,
    DeliveryCharge DECIMAL(10,2) NOT NULL,

    ReceivedBy VARCHAR(100),
    DeliveredDate DATETIME,

    FOREIGN KEY (SenderID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ReceiverID) REFERENCES Customers(CustomerID),

    FOREIGN KEY (OriginBranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (DestinationBranchID) REFERENCES Branches(BranchID)
);


CREATE TABLE TrackingHistory (
    HistoryID INT IDENTITY(1,1) PRIMARY KEY,
    ShipmentID INT NOT NULL,
    Status VARCHAR(50) NOT NULL,
    Location VARCHAR(200),
    UpdateDate DATETIME DEFAULT GETDATE(),
    Notes VARCHAR(255),

    FOREIGN KEY (ShipmentID)
    REFERENCES Shipments(ShipmentID)
);


CREATE TABLE CourierAssignments (
    AssignmentID INT IDENTITY(1,1) PRIMARY KEY,
    ShipmentID INT NOT NULL,
    CourierID INT NOT NULL,
    AssignedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (ShipmentID)
    REFERENCES Shipments(ShipmentID),

    FOREIGN KEY (CourierID)
    REFERENCES Couriers(CourierID)
);


CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    ShipmentID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentDate DATETIME DEFAULT GETDATE(),
    PaymentMethod VARCHAR(50),
    PaymentStatus VARCHAR(30),

    FOREIGN KEY (ShipmentID)
    REFERENCES Shipments(ShipmentID)
);






INSERT INTO Users
(FullName, Username, PasswordHash, UserRole)
VALUES
('Admin User', 'admin', 'HASH_PLACEHOLDER', 'Admin'),
('Staff User', 'staff', 'HASH_PLACEHOLDER', 'Staff');

INSERT INTO Customers
(FullName, Phone, Address, Email)
VALUES
('Ahmed Ali', '0612345678', 'Kaxda, Mogadishu', 'ahmed@gmail.com'),
('Mohamed Hassan', '0612345679', 'Hodan, Mogadishu', 'mohamed@gmail.com'),
('Abdullahi Omar', '0612345680', 'Wadajir, Mogadishu', 'abdullahi@gmail.com'),
('Fatima Abdi', '0612345681', 'Hamarweyne, Mogadishu', 'fatima@gmail.com'),
('Amina Yusuf', '0612345682', 'Kahda, Mogadishu', 'amina@gmail.com');

INSERT INTO Branches
(BranchName, Location, Phone)
VALUES
('Main Branch', 'Mogadishu', '0611111111'),
('dharkeynley Branch', 'Kaxda', '0611111112'),
('wadajir Branch', 'Hodan', '0611111113'),
('kaxda  Branch', 'Wadajir', '0611111114');

INSERT INTO Couriers
(FullName, Phone, Address)
VALUES
('Abdi Yusuf', '0622222221', 'Kaxda'),
('Hassan Mohamed', '0622222222', 'Hodan'),
('Ali Ahmed', '0622222223', 'Wadajir'),
('Omar Abdullahi', '0622222224', 'Mogadishu');

INSERT INTO Shipments
(
    TrackingNumber,
    SenderID,
    ReceiverID,
    OriginBranchID,
    DestinationBranchID,
    Description,
    Weight,
    ShipmentDate,
    ExpectedDeliveryDate,
    CurrentStatus,
    DeliveryCharge
)
VALUES
('TRK001', 1, 2, 1, 2, 'Documents', 1.50, '2026-12-15', '2026-12-20', 'Pending', 5.00),

('TRK002', 2, 3, 2, 3, 'Mobile Phone', 0.80, '2026-12-16', '2026-12-21', 'In Transit', 8.00),

('TRK003', 3, 4, 3, 4, 'Clothes', 3.00, '2026-12-17', '2026-12-22', 'Delivered', 6.00),

('TRK004', 4, 5, 4, 1, 'Books', 2.50, '2026-12-18', '2026-12-23', 'Pending', 7.00),

('TRK005', 5, 1, 1, 3, 'Electronics', 4.00, '2026-12-19', '2026-12-24', 'In Transit', 10.00);


INSERT INTO TrackingHistory
(ShipmentID, Status, Location, UpdateDate, Notes)
VALUES
(1, 'Pending', 'Mogadishu', '2026-12-15', 'Shipment registered'),

(2, 'In Transit', 'Kaxda Branch', '2026-12-16', 'Shipment dispatched'),

(3, 'Delivered', 'Wadajir', '2026-12-17', 'Shipment delivered successfully'),

(4, 'Pending', 'Hodan Branch', '2026-12-18', 'Shipment received'),

(5, 'In Transit', 'Mogadishu', '2026-12-19', 'Shipment on the way');

INSERT INTO CourierAssignments
(ShipmentID, CourierID, AssignedDate)
VALUES
(1, 1, '2026-12-15'),
(2, 2, '2026-12-16'),
(3, 3, '2026-12-17'),
(4, 4, '2026-12-18'),
(5, 1, '2026-12-19');

INSERT INTO Payments
(ShipmentID, Amount, PaymentDate, PaymentMethod, PaymentStatus)
VALUES
(1, 5.00, '2026-12-15', 'Cash', 'Paid'),
(2, 8.00, '2026-12-16', 'Mobile Money', 'Paid'),
(3, 6.00, '2026-12-17', 'Cash', 'Paid'),
(4, 7.00, '2026-12-18', 'Mobile Money', 'Pending'),
(5, 10.00, '2026-12-19', 'Cash', 'Paid');

SELECT * FROM Users;
SELECT * FROM Customers;
SELECT * FROM Branches;
SELECT * FROM Couriers;
SELECT * FROM Shipments;
SELECT * FROM TrackingHistory;
SELECT * FROM CourierAssignments;
SELECT * FROM Payments;


