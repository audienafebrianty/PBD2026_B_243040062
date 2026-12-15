---------------------------------------------------------------------
-- Script Database Praktikum Pemrograman Basis Data
-- Modul VI - T-SQL Programming Part I (Programming Fundamental)
--
-- Database : PBDModul6
-- Schemas  : Person, Production, Sales
-- Tables   : Person.Person, Production.Product,
--            Production.ProductInventory, Sales.SalesOrderHeader,
--            Sales.SalesOrderDetail
-- Supported: SQL Server 2012+ (SSMS / DataGrip / Docker SQL Server)
---------------------------------------------------------------------

USE master;
GO

IF DB_ID(N'PBDModul6') IS NOT NULL
BEGIN
    ALTER DATABASE PBDModul6 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE PBDModul6;
END
GO

CREATE DATABASE PBDModul6;
GO

USE PBDModul6;
GO

---------------------------------------------------------------------
-- Create Schemas
---------------------------------------------------------------------
CREATE SCHEMA Person AUTHORIZATION dbo;
GO
CREATE SCHEMA Production AUTHORIZATION dbo;
GO
CREATE SCHEMA Sales AUTHORIZATION dbo;
GO

---------------------------------------------------------------------
-- Create Tables
---------------------------------------------------------------------

-- 1. Person.Person
CREATE TABLE Person.Person
(
    BusinessEntityID INT          NOT NULL IDENTITY(1, 1),
    FirstName        NVARCHAR(50) NOT NULL,
    LastName         NVARCHAR(50) NOT NULL,
    EmailPromotion   INT          NOT NULL CONSTRAINT DF_Person_EmailPromotion DEFAULT (0),
    ModifiedDate     DATETIME     NOT NULL CONSTRAINT DF_Person_ModifiedDate DEFAULT (GETDATE()),
    CONSTRAINT PK_Person_BusinessEntityID PRIMARY KEY CLUSTERED (BusinessEntityID)
);

-- 2. Production.Product
-- Catatan: ProductID dibuat non-IDENTITY agar Latihan 27
-- (INSERT INTO Production.Product (ProductID, Name) VALUES (1, 'Duplicate'))
-- benar-benar memicu pelanggaran PRIMARY KEY (Msg 2627) sesuai skenario modul.
CREATE TABLE Production.Product
(
    ProductID        INT          NOT NULL,
    Name             NVARCHAR(50) NOT NULL,
    ProductNumber    NVARCHAR(25) NOT NULL CONSTRAINT DF_Product_ProductNumber DEFAULT (N'TEMP-000'),
    Color            NVARCHAR(15) NULL,
    StandardCost     MONEY        NOT NULL CONSTRAINT DF_Product_StandardCost DEFAULT (0.00),
    ListPrice        MONEY        NOT NULL CONSTRAINT DF_Product_ListPrice DEFAULT (0.00),
    SafetyStockLevel SMALLINT     NOT NULL CONSTRAINT DF_Product_SafetyStockLevel DEFAULT (500),
    ModifiedDate     DATETIME     NOT NULL CONSTRAINT DF_Product_ModifiedDate DEFAULT (GETDATE()),
    CONSTRAINT PK_Product_ProductID PRIMARY KEY CLUSTERED (ProductID),
    CONSTRAINT CK_Product_ListPrice CHECK (ListPrice >= 0.00)
);

-- 3. Production.ProductInventory
CREATE TABLE Production.ProductInventory
(
    ProductID    INT      NOT NULL,
    LocationID   SMALLINT NOT NULL,
    Quantity     SMALLINT NOT NULL,
    ModifiedDate DATETIME NOT NULL CONSTRAINT DF_ProductInventory_ModifiedDate DEFAULT (GETDATE()),
    CONSTRAINT PK_ProductInventory PRIMARY KEY CLUSTERED (ProductID, LocationID),
    CONSTRAINT FK_ProductInventory_Product FOREIGN KEY (ProductID) REFERENCES Production.Product(ProductID),
    CONSTRAINT CK_ProductInventory_Quantity CHECK (Quantity >= 0)
);

-- 4. Sales.SalesOrderHeader
CREATE TABLE Sales.SalesOrderHeader
(
    SalesOrderID     INT      NOT NULL IDENTITY(43659, 1),
    SalesOrderNumber AS (ISNULL(N'SO' + CONVERT(NVARCHAR(23), SalesOrderID), N'*** ERROR ***')),
    OrderDate        DATETIME NOT NULL,
    DueDate          DATETIME NOT NULL,
    ShipDate         DATETIME NULL,
    CustomerID       INT      NOT NULL,
    SubTotal         MONEY    NOT NULL CONSTRAINT DF_SalesOrderHeader_SubTotal DEFAULT (0.00),
    TaxAmt           MONEY    NOT NULL CONSTRAINT DF_SalesOrderHeader_TaxAmt DEFAULT (0.00),
    Freight          MONEY    NOT NULL CONSTRAINT DF_SalesOrderHeader_Freight DEFAULT (0.00),
    TotalDue         MONEY    NOT NULL,
    ModifiedDate     DATETIME NOT NULL CONSTRAINT DF_SalesOrderHeader_ModifiedDate DEFAULT (GETDATE()),
    CONSTRAINT PK_SalesOrderHeader_SalesOrderID PRIMARY KEY CLUSTERED (SalesOrderID),
    CONSTRAINT FK_SalesOrderHeader_Person FOREIGN KEY (CustomerID) REFERENCES Person.Person(BusinessEntityID)
);

-- 5. Sales.SalesOrderDetail
CREATE TABLE Sales.SalesOrderDetail
(
    SalesOrderID       INT      NOT NULL,
    SalesOrderDetailID INT      NOT NULL IDENTITY(1, 1),
    ProductID          INT      NOT NULL,
    OrderQty           SMALLINT NOT NULL,
    UnitPrice          MONEY    NOT NULL,
    LineTotal          AS (ISNULL(UnitPrice * OrderQty, 0.0)),
    ModifiedDate       DATETIME NOT NULL CONSTRAINT DF_SalesOrderDetail_ModifiedDate DEFAULT (GETDATE()),
    CONSTRAINT PK_SalesOrderDetail PRIMARY KEY CLUSTERED (SalesOrderID, SalesOrderDetailID),
    CONSTRAINT FK_SalesOrderDetail_Header FOREIGN KEY (SalesOrderID) REFERENCES Sales.SalesOrderHeader(SalesOrderID),
    CONSTRAINT FK_SalesOrderDetail_Product FOREIGN KEY (ProductID) REFERENCES Production.Product(ProductID),
    CONSTRAINT CK_SalesOrderDetail_OrderQty CHECK (OrderQty > 0)
);
GO

---------------------------------------------------------------------
-- Populate Tables
---------------------------------------------------------------------
SET NOCOUNT ON;

-- Populate Person.Person
SET IDENTITY_INSERT Person.Person ON;
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (1, N'Ken', N'Sanchez', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (2, N'Terri', N'Duffy', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (3, N'Roberto', N'Tamburello', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (4, N'Rob', N'Walters', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (5, N'Gail', N'Erickson', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (6, N'Jossef', N'Goldberg', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (7, N'Dylan', N'Miller', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (8, N'Diane', N'Margheim', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (9, N'Gigi', N'Matthew', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (10, N'Michael', N'Raheem', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (11, N'Ovidiu', N'Cracium', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (12, N'Thierry', N'D''Hers', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (13, N'Janice', N'Galvin', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (14, N'Michael', N'Sullivan', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (15, N'Sharon', N'Salavaria', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (16, N'David', N'Bradley', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (17, N'Kevin', N'Brown', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (18, N'John', N'Wood', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (19, N'Mary', N'Gibson', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (20, N'Wanida', N'Benshoof', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (21, N'Terry', N'Eminhizer', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (22, N'Sariya', N'Harnpadoungsataya', 0);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (23, N'Mary', N'Dempsey', 1);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (24, N'Jill', N'Williams', 2);
INSERT INTO Person.Person (BusinessEntityID, FirstName, LastName, EmailPromotion) VALUES (25, N'James', N'Hamilton', 0);
SET IDENTITY_INSERT Person.Person OFF;
GO

-- Populate Production.Product
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (1, N'Adjustable Race', N'AR-5381', NULL, 0.00, 15.00, 1000);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (2, N'Bearing Ball', N'BA-8327', NULL, 0.00, 12.50, 1000);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (3, N'BB Ball Bearing', N'BE-2349', NULL, 0.00, 18.00, 800);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (4, N'Headset Ball Bearings', N'BE-2908', NULL, 0.00, 22.00, 800);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (5, N'Blade', N'BL-2036', N'Silver', 15.00, 35.00, 800);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (707, N'Sport-100 Helmet, Red', N'HL-U509-R', N'Red', 13.09, 34.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (708, N'Sport-100 Helmet, Black', N'HL-U509', N'Black', 13.09, 34.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (709, N'Mountain Bike Socks, M', N'SO-B909-M', N'White', 3.40, 9.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (710, N'Mountain Bike Socks, L', N'SO-B909-L', N'White', 3.40, 9.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (711, N'Sport-100 Helmet, Blue', N'HL-U509-B', N'Blue', 13.09, 34.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (712, N'AWC Logo Cap', N'CA-1098', N'Multi', 6.92, 8.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (713, N'Long-Sleeve Logo Jersey, S', N'LJ-0192-S', N'Multi', 38.49, 49.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (714, N'Long-Sleeve Logo Jersey, M', N'LJ-0192-M', N'Multi', 38.49, 49.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (715, N'Long-Sleeve Logo Jersey, L', N'LJ-0192-L', N'Multi', 38.49, 49.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (716, N'Long-Sleeve Logo Jersey, XL', N'LJ-0192-X', N'Multi', 38.49, 49.99, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (717, N'HL Road Frame - Red, 62', N'FR-R92R-62', N'Red', 868.63, 1431.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (718, N'HL Road Frame - Red, 44', N'FR-R92R-44', N'Red', 868.63, 1431.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (719, N'HL Road Frame - Red, 48', N'FR-R92R-48', N'Red', 868.63, 1431.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (720, N'HL Road Frame - Red, 52', N'FR-R92R-52', N'Red', 868.63, 1431.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (721, N'HL Road Frame - Black, 58', N'FR-R92B-58', N'Black', 1059.31, 1431.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (722, N'LL Road Frame - Black, 58', N'FR-R38B-58', N'Black', 204.63, 337.22, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (723, N'LL Road Frame - Black, 60', N'FR-R38B-60', N'Black', 204.63, 337.22, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (724, N'LL Road Frame - Red, 44', N'FR-R38R-44', N'Red', 187.16, 337.22, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (725, N'LL Road Frame - Red, 52', N'FR-R38R-52', N'Red', 187.16, 337.22, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (726, N'Road-150 Red, 62', N'BK-R93R-62', N'Red', 2171.29, 3578.27, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (727, N'Road-150 Red, 44', N'BK-R93R-44', N'Red', 2171.29, 3578.27, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (728, N'Road-150 Black, 48', N'BK-R93B-48', N'Black', 2171.29, 3578.27, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (729, N'Road-250 Red, 52', N'BK-R89R-52', N'Red', 1518.79, 2443.35, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (730, N'Road-250 Black, 58', N'BK-R89B-58', N'Black', 1554.95, 2443.35, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (731, N'Mountain-100 Silver, 38', N'BK-M82S-38', N'Silver', 1912.15, 3399.99, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (732, N'Mountain-100 Black, 42', N'BK-M82B-42', N'Black', 1898.09, 3374.99, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (733, N'Mountain-200 Silver, 46', N'BK-M68S-46', N'Silver', 1265.62, 2319.99, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (734, N'Mountain-200 Black, 38', N'BK-M68B-38', N'Black', 1251.98, 2294.99, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (735, N'Touring-1000 Blue, 50', N'BK-T79U-50', N'Blue', 1481.94, 2384.07, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (736, N'Touring-1000 Yellow, 54', N'BK-T79Y-54', N'Yellow', 1481.94, 2384.07, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (737, N'Touring-2000 Blue, 46', N'BK-T44U-46', N'Blue', 755.15, 1214.85, 100);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (738, N'Classic Vest, M', N'VE-C304-M', N'Blue', 23.75, 63.50, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (739, N'Half-Finger Gloves, M', N'GL-H102-M', N'Black', 9.16, 24.49, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (740, N'All-Purpose Bike Stand', N'ST-1401', N'Grey', 59.47, 159.00, 500);
INSERT INTO Production.Product (ProductID, Name, ProductNumber, Color, StandardCost, ListPrice, SafetyStockLevel) VALUES (741, N'Racing Water Bottle', N'WB-H098', N'Blue', 1.87, 4.99, 1000);
GO

-- Populate Production.ProductInventory
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (707, 1, 120);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (707, 2, 85);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (708, 1, 0);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (1, 1, 299);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (2, 1, 178);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (2, 2, 135);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (3, 1, 32);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (4, 1, 141);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (4, 2, 37);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (5, 1, 84);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (709, 1, 242);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (710, 1, 110);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (710, 2, 143);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (711, 1, 30);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (712, 1, 271);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (712, 2, 32);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (713, 1, 219);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (714, 1, 94);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (714, 2, 105);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (715, 1, 159);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (716, 1, 145);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (716, 2, 25);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (717, 1, 74);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (718, 1, 259);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (718, 2, 51);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (719, 1, 191);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (720, 1, 233);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (720, 2, 138);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (721, 1, 106);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (722, 1, 13);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (722, 2, 137);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (723, 1, 187);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (724, 1, 212);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (724, 2, 71);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (725, 1, 289);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (726, 1, 200);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (726, 2, 112);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (727, 1, 166);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (728, 1, 41);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (728, 2, 84);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (729, 1, 33);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (730, 1, 46);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (730, 2, 146);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (731, 1, 204);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (732, 1, 89);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (732, 2, 77);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (733, 1, 34);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (734, 1, 219);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (734, 2, 32);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (735, 1, 194);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (736, 1, 93);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (736, 2, 103);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (737, 1, 169);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (738, 1, 145);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (738, 2, 142);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (739, 1, 133);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (740, 1, 120);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (740, 2, 13);
INSERT INTO Production.ProductInventory (ProductID, LocationID, Quantity) VALUES (741, 1, 106);
GO

-- Populate Sales.SalesOrderHeader
SET IDENTITY_INSERT Sales.SalesOrderHeader ON;
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43659, '2023-01-01', '2023-01-08', '2023-01-13', 1, 23855.91, 2385.59, 596.40, 26837.90);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43660, '2023-02-01', '2023-02-08', '2023-02-07', 2, 87.99, 8.80, 2.20, 98.99);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43661, '2023-03-01', '2023-03-08', '2023-03-05', 3, 1431.50, 143.15, 35.79, 1610.44);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43662, '2023-04-01', '2023-04-08', '2023-04-11', 4, 15436.48, 1543.65, 385.91, 17366.04);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43663, '2023-05-01', '2023-05-08', '2023-05-05', 5, 2780.38, 278.04, 69.51, 3127.93);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43664, '2023-06-01', '2023-06-08', '2023-06-07', 6, 26372.68, 2637.27, 659.32, 29669.27);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43665, '2024-01-01', '2024-01-08', '2024-01-10', 7, 8423.76, 842.38, 210.59, 9476.73);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43666, '2024-03-01', '2024-03-08', '2024-03-04', 8, 9279.96, 928.00, 232.00, 10439.96);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43667, '2024-07-01', '2024-07-08', '2024-07-05', 9, 16327.74, 1632.77, 408.19, 18368.70);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43668, '2024-10-01', '2024-10-08', '2024-10-13', 10, 77.92, 7.79, 1.95, 87.66);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43669, '2023-01-15', '2023-01-22', '2023-01-17', 11, 4294.50, 429.45, 107.36, 4831.31);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43670, '2023-02-14', '2023-02-21', '2023-02-20', 12, 7152.21, 715.22, 178.81, 8046.24);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43671, '2023-03-20', '2023-03-27', '2023-03-29', 13, 11614.92, 1161.49, 290.37, 13066.78);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43672, '2023-04-18', '2023-04-25', '2023-04-24', 14, 38818.09, 3881.81, 970.45, 43670.35);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43673, '2023-05-22', '2023-05-29', '2023-05-27', 15, 3002.96, 300.30, 75.07, 3378.33);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43674, '2023-06-11', '2023-06-18', '2023-06-22', 16, 8608.00, 860.80, 215.20, 9684.00);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43675, '2023-07-09', '2023-07-16', '2023-07-12', 17, 4791.25, 479.13, 119.78, 5390.16);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43676, '2023-08-25', '2023-09-01', '2023-08-29', 18, 8503.95, 850.39, 212.60, 9566.94);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43677, '2023-09-12', '2023-09-19', '2023-09-23', 19, 9536.28, 953.63, 238.41, 10728.32);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43678, '2023-10-05', '2023-10-12', '2023-10-09', 20, 294.92, 29.49, 7.37, 331.78);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43679, '2023-11-19', '2023-11-26', '2023-11-22', 21, 5072.42, 507.24, 126.81, 5706.47);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43680, '2023-12-08', '2023-12-15', '2023-12-20', 22, 28836.10, 2883.61, 720.90, 32440.61);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43681, '2024-01-14', '2024-01-21', '2024-01-19', 23, 13481.55, 1348.15, 337.04, 15166.74);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43682, '2024-02-21', '2024-02-28', '2024-02-25', 24, 16118.57, 1611.86, 402.96, 18133.39);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43683, '2024-03-17', '2024-03-24', '2024-03-30', 25, 69.98, 7.00, 1.75, 78.73);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43684, '2024-04-28', '2024-05-05', '2024-05-04', 1, 5398.31, 539.83, 134.96, 6073.10);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43685, '2024-05-10', '2024-05-17', '2024-05-16', 2, 14568.04, 1456.80, 364.20, 16389.04);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43686, '2024-06-19', '2024-06-26', '2024-06-30', 3, 22901.12, 2290.11, 572.53, 25763.76);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43687, '2024-07-23', '2024-07-30', '2024-07-25', 4, 38.00, 3.80, 0.95, 42.75);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43688, '2024-08-15', '2024-08-22', '2024-08-17', 5, 66.50, 6.65, 1.66, 74.81);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43689, '2024-09-04', '2024-09-11', '2024-09-14', 6, 100.50, 10.05, 2.51, 113.06);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43690, '2024-10-29', '2024-11-05', '2024-11-01', 7, 4639.98, 464.00, 116.00, 5219.98);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43691, '2024-11-11', '2024-11-18', '2024-11-17', 8, 9855.26, 985.53, 246.38, 11087.17);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43692, '2024-12-03', '2024-12-10', '2024-12-17', 9, 11970.34, 1197.03, 299.26, 13466.63);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43693, '2025-01-01', '2025-01-08', '2025-01-05', 10, 2805.04, 280.50, 70.13, 3155.67);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43694, '2025-02-14', '2025-02-21', '2025-02-18', 11, 9758.73, 975.87, 243.97, 10978.57);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43695, '2025-03-22', '2025-03-29', '2025-04-05', 12, 28626.16, 2862.62, 715.65, 32204.43);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43696, '2025-04-10', '2025-04-17', '2025-04-13', 13, 2824.76, 282.48, 70.62, 3177.86);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43697, '2025-05-01', '2025-05-08', '2025-05-05', 14, 2863.00, 286.30, 71.58, 3220.88);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43698, '2025-06-18', '2025-06-25', '2025-07-01', 15, 21285.63, 2128.56, 532.14, 23946.33);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43699, '2025-07-07', '2025-07-14', '2025-07-11', 16, 7157.50, 715.75, 178.94, 8052.19);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43700, '2025-08-19', '2025-08-26', '2025-08-25', 17, 2706.30, 270.63, 67.66, 3044.59);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43701, '2025-09-25', '2025-10-02', '2025-10-04', 18, 66.00, 6.60, 1.65, 74.25);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43702, '2025-10-12', '2025-10-19', '2025-10-15', 19, 4896.68, 489.67, 122.42, 5508.77);
INSERT INTO Sales.SalesOrderHeader (SalesOrderID, OrderDate, DueDate, ShipDate, CustomerID, SubTotal, TaxAmt, Freight, TotalDue) VALUES (43703, '2025-11-01', '2025-11-08', '2025-11-03', 20, 18803.88, 1880.39, 470.10, 21154.37);
SET IDENTITY_INSERT Sales.SalesOrderHeader OFF;
GO

-- Populate Sales.SalesOrderDetail
SET IDENTITY_INSERT Sales.SalesOrderDetail ON;
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43659, 1, 710, 4, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43659, 2, 712, 2, 8.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43659, 3, 731, 7, 3399.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43660, 4, 710, 4, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43660, 5, 714, 1, 49.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43661, 6, 719, 1, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43662, 7, 710, 5, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43662, 8, 731, 2, 3399.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43662, 9, 718, 6, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43663, 10, 723, 4, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43663, 11, 719, 1, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43664, 12, 732, 7, 3374.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43664, 13, 724, 8, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43664, 14, 713, 1, 49.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43665, 15, 722, 8, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43665, 16, 719, 4, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43666, 17, 733, 4, 2319.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43667, 18, 724, 6, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43667, 19, 735, 6, 2384.07);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43668, 20, 741, 8, 4.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43668, 21, 709, 4, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43669, 22, 717, 3, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43670, 23, 735, 3, 2384.07);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43671, 24, 733, 5, 2319.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43671, 25, 741, 3, 4.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43672, 26, 717, 7, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43672, 27, 739, 7, 24.49);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43672, 28, 726, 8, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43673, 29, 719, 2, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43673, 30, 707, 4, 34.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43674, 31, 717, 6, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43674, 32, 710, 2, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43675, 33, 727, 1, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43675, 34, 740, 7, 159.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43675, 35, 716, 2, 49.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43676, 36, 737, 7, 1214.85);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43677, 37, 735, 4, 2384.07);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43678, 38, 707, 7, 34.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43678, 39, 714, 1, 49.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43679, 40, 729, 1, 2443.35);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43679, 41, 5, 7, 35.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43679, 42, 735, 1, 2384.07);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43680, 43, 711, 6, 34.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43680, 44, 726, 8, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43681, 45, 728, 3, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43681, 46, 722, 8, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43681, 47, 739, 2, 24.49);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43682, 48, 719, 1, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43682, 49, 712, 3, 8.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43682, 50, 730, 6, 2443.35);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43683, 51, 711, 2, 34.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43684, 52, 723, 6, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43684, 53, 732, 1, 3374.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43685, 54, 738, 4, 63.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43685, 55, 727, 2, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43685, 56, 721, 5, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43686, 57, 719, 1, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43686, 58, 727, 6, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43687, 59, 710, 4, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43688, 60, 710, 7, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43689, 61, 710, 3, 9.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43689, 62, 3, 4, 18.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43690, 63, 733, 2, 2319.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43691, 64, 722, 1, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43691, 65, 718, 5, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43691, 66, 725, 7, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43692, 67, 714, 1, 49.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43692, 68, 736, 5, 2384.07);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43693, 69, 723, 7, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43693, 70, 738, 7, 63.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43694, 71, 734, 3, 2294.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43694, 72, 723, 8, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43694, 73, 4, 8, 22.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43695, 74, 726, 1, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43695, 75, 728, 6, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43695, 76, 727, 1, 3578.27);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43696, 77, 738, 2, 63.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43696, 78, 722, 8, 337.22);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43697, 79, 721, 2, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43698, 80, 729, 2, 2443.35);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43698, 81, 740, 1, 159.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43698, 82, 733, 7, 2319.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43699, 83, 718, 3, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43699, 84, 721, 2, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43700, 85, 729, 1, 2443.35);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43700, 86, 708, 5, 34.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43700, 87, 4, 4, 22.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43701, 88, 4, 3, 22.00);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43702, 89, 730, 2, 2443.35);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43702, 90, 741, 2, 4.99);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43703, 91, 719, 5, 1431.50);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43703, 92, 739, 7, 24.49);
INSERT INTO Sales.SalesOrderDetail (SalesOrderID, SalesOrderDetailID, ProductID, OrderQty, UnitPrice) VALUES (43703, 93, 734, 5, 2294.99);
SET IDENTITY_INSERT Sales.SalesOrderDetail OFF;
GO

PRINT 'Database PBDModul6 berhasil dibuat dan diisi data sampel Modul VI.';
GO
