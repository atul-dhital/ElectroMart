-- ============================================================
-- ElectroMart Database Setup Script
-- SQL Server 2022  |  Run in SSMS as sa
-- ============================================================
USE master;
GO
IF DB_ID('ElectroMartDB') IS NOT NULL
    DROP DATABASE ElectroMartDB;
GO
CREATE DATABASE ElectroMartDB;
GO
USE ElectroMartDB;
GO

-- ADMINS
CREATE TABLE Admins (
    AdminID      INT IDENTITY PRIMARY KEY,
    Username     NVARCHAR(50)  NOT NULL UNIQUE,
    Email        NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(256) NOT NULL,
    FullName     NVARCHAR(100) NOT NULL,
    IsActive     BIT DEFAULT 1,
    CreatedAt    DATETIME DEFAULT GETDATE()
);

-- USERS
CREATE TABLE Users (
    UserID       INT IDENTITY PRIMARY KEY,
    FirstName    NVARCHAR(50)  NOT NULL,
    LastName     NVARCHAR(50)  NOT NULL,
    Email        NVARCHAR(100) NOT NULL UNIQUE,
    Phone        NVARCHAR(20),
    PasswordHash NVARCHAR(256) NOT NULL,
    Address      NVARCHAR(255),
    City         NVARCHAR(50),
    IsActive     BIT DEFAULT 1,
    CreatedAt    DATETIME DEFAULT GETDATE()
);

-- CATEGORIES
CREATE TABLE Categories (
    CategoryID  INT IDENTITY PRIMARY KEY,
    Name        NVARCHAR(100) NOT NULL,
    Slug        NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500),
    IsActive    BIT DEFAULT 1,
    SortOrder   INT DEFAULT 0,
    CreatedAt   DATETIME DEFAULT GETDATE()
);

-- PRODUCTS
CREATE TABLE Products (
    ProductID     INT IDENTITY PRIMARY KEY,
    CategoryID    INT NOT NULL REFERENCES Categories(CategoryID),
    Name          NVARCHAR(200) NOT NULL,
    Slug          NVARCHAR(200) NOT NULL UNIQUE,
    Description   NVARCHAR(MAX),
    Price         DECIMAL(10,2) NOT NULL,
    DiscountPrice DECIMAL(10,2) NULL,
    Stock         INT DEFAULT 0,
    SKU           NVARCHAR(50),
    Brand         NVARCHAR(100),
    MainImage     NVARCHAR(255),
    IsFeatured    BIT DEFAULT 0,
    IsActive      BIT DEFAULT 1,
    CreatedAt     DATETIME DEFAULT GETDATE()
);

-- CART
CREATE TABLE Cart (
    CartID    INT IDENTITY PRIMARY KEY,
    UserID    INT NOT NULL REFERENCES Users(UserID) ON DELETE CASCADE,
    ProductID INT NOT NULL REFERENCES Products(ProductID) ON DELETE CASCADE,
    Quantity  INT NOT NULL DEFAULT 1,
    AddedAt   DATETIME DEFAULT GETDATE(),
    UNIQUE(UserID, ProductID)
);

-- WISHLIST
CREATE TABLE Wishlist (
    WishlistID INT IDENTITY PRIMARY KEY,
    UserID     INT NOT NULL REFERENCES Users(UserID) ON DELETE CASCADE,
    ProductID  INT NOT NULL REFERENCES Products(ProductID) ON DELETE CASCADE,
    AddedAt    DATETIME DEFAULT GETDATE(),
    UNIQUE(UserID, ProductID)
);

-- COUPONS
CREATE TABLE Coupons (
    CouponID      INT IDENTITY PRIMARY KEY,
    Code          NVARCHAR(50)  NOT NULL UNIQUE,
    DiscountType  NVARCHAR(10)  NOT NULL DEFAULT 'percent', -- percent | flat
    DiscountValue DECIMAL(10,2) NOT NULL,
    MinOrder      DECIMAL(10,2) DEFAULT 0,
    MaxUses       INT DEFAULT 0,
    UsedCount     INT DEFAULT 0,
    ExpiresAt     DATETIME,
    IsActive      BIT DEFAULT 1,
    CreatedAt     DATETIME DEFAULT GETDATE()
);

-- ORDERS
CREATE TABLE Orders (
    OrderID       INT IDENTITY PRIMARY KEY,
    UserID        INT NOT NULL REFERENCES Users(UserID),
    OrderCode     NVARCHAR(20)  NOT NULL UNIQUE,
    Status        NVARCHAR(20)  NOT NULL DEFAULT 'Pending',
    PaymentMethod NVARCHAR(20)  NOT NULL DEFAULT 'COD',
    PaymentStatus NVARCHAR(20)  NOT NULL DEFAULT 'Unpaid',
    SubTotal      DECIMAL(10,2) NOT NULL,
    Delivery      DECIMAL(10,2) DEFAULT 0,
    Discount      DECIMAL(10,2) DEFAULT 0,
    Total         DECIMAL(10,2) NOT NULL,
    CouponCode    NVARCHAR(50),
    ShipName      NVARCHAR(100) NOT NULL,
    ShipPhone     NVARCHAR(20)  NOT NULL,
    ShipAddress   NVARCHAR(255) NOT NULL,
    ShipCity      NVARCHAR(50)  NOT NULL,
    Notes         NVARCHAR(500),
    PlacedAt      DATETIME DEFAULT GETDATE(),
    UpdatedAt     DATETIME DEFAULT GETDATE()
);

-- ORDER ITEMS
CREATE TABLE OrderItems (
    ItemID      INT IDENTITY PRIMARY KEY,
    OrderID     INT NOT NULL REFERENCES Orders(OrderID) ON DELETE CASCADE,
    ProductID   INT NOT NULL REFERENCES Products(ProductID),
    ProductName NVARCHAR(200) NOT NULL,
    Price       DECIMAL(10,2) NOT NULL,
    Quantity    INT NOT NULL
);

-- REVIEWS
CREATE TABLE Reviews (
    ReviewID   INT IDENTITY PRIMARY KEY,
    ProductID  INT NOT NULL REFERENCES Products(ProductID) ON DELETE CASCADE,
    UserID     INT NOT NULL REFERENCES Users(UserID),
    Rating     INT NOT NULL CHECK(Rating BETWEEN 1 AND 5),
    Body       NVARCHAR(MAX),
    IsApproved BIT DEFAULT 0,
    CreatedAt  DATETIME DEFAULT GETDATE()
);

-- INDEXES
CREATE INDEX IX_Products_Cat     ON Products(CategoryID);
CREATE INDEX IX_Products_Active  ON Products(IsActive);
CREATE INDEX IX_Cart_User        ON Cart(UserID);
CREATE INDEX IX_Orders_User      ON Orders(UserID);
CREATE INDEX IX_Orders_Status    ON Orders(Status);
GO

-- ============================================================
-- SEED DATA
-- ============================================================

-- Admin: password = Admin@123
INSERT INTO Admins (Username,Email,PasswordHash,FullName) VALUES
('admin','admin@electromart.com',
 UPPER(CONVERT(NVARCHAR(512),HASHBYTES('SHA2_256','Admin@123'),2)),
 'Super Admin');

-- Categories
INSERT INTO Categories (Name,Slug,SortOrder) VALUES
('Smartphones','smartphones',1),
('Laptops','laptops',2),
('Audio','audio',3),
('Cameras','cameras',4),
('Smart Home','smart-home',5),
('Accessories','accessories',6);

-- Products
INSERT INTO Products (CategoryID,Name,Slug,Description,Price,DiscountPrice,Stock,SKU,Brand,IsFeatured) VALUES
(1,'Samsung Galaxy S24 Ultra','samsung-galaxy-s24-ultra','Snapdragon 8 Gen 3, 200MP camera, S Pen.',149999,139999,25,'SGS24U','Samsung',1),
(1,'iPhone 15 Pro','iphone-15-pro','A17 Pro chip, titanium design, ProRes video.',179999,NULL,15,'IP15P','Apple',1),
(1,'OnePlus 12','oneplus-12','Snapdragon 8 Gen 3, 100W charging.',89999,84999,30,'OP12','OnePlus',0),
(2,'MacBook Pro 14 M3','macbook-pro-14-m3','M3 Pro chip, Liquid Retina XDR, 22hr battery.',299999,289999,10,'MBP14','Apple',1),
(2,'Lenovo ThinkPad X1','lenovo-thinkpad-x1','Intel i7, 16GB RAM, ultra-light business laptop.',189999,179999,12,'LX1C','Lenovo',0),
(2,'ASUS ROG Zephyrus G14','asus-rog-g14','Ryzen 9, RTX 4060, QHD 165Hz gaming laptop.',174999,164999,8,'ROGG14','ASUS',1),
(3,'Sony WH-1000XM5','sony-wh1000xm5','Industry-leading noise cancellation, 30hr battery.',39999,34999,40,'SWXM5','Sony',1),
(3,'Apple AirPods Pro 2','airpods-pro-2','ANC, Spatial Audio, MagSafe charging.',29999,NULL,35,'APP2','Apple',0),
(3,'JBL Charge 5','jbl-charge-5','IP67 waterproof, 20hr playtime, powerbank.',14999,12999,50,'JBLC5','JBL',0),
(4,'Sony A7 IV','sony-a7-iv','33MP full-frame, 4K60p video, real-time AF.',299999,279999,6,'SA7IV','Sony',1),
(5,'Amazon Echo Dot 5','echo-dot-5','Compact smart speaker with Alexa.',6999,5499,60,'AED5','Amazon',0),
(6,'Anker 65W GaN Charger','anker-65w-gan','3-port GaN charger, USB-C PD.',3999,3499,80,'ANK65W','Anker',0);

-- Sample users (password = User@123)
INSERT INTO Users (FirstName,LastName,Email,Phone,PasswordHash,Address,City) VALUES
('Ram','Sharma','ram@example.com','9841000001',
 UPPER(CONVERT(NVARCHAR(512),HASHBYTES('SHA2_256','User@123'),2)),
 'Baneshwor-10','Kathmandu'),
('Sita','Tamang','sita@example.com','9841000002',
 UPPER(CONVERT(NVARCHAR(512),HASHBYTES('SHA2_256','User@123'),2)),
 'Lalitpur-3','Lalitpur');

-- Coupons
INSERT INTO Coupons (Code,DiscountType,DiscountValue,MinOrder,MaxUses,ExpiresAt) VALUES
('WELCOME10','percent',10,5000,100,DATEADD(YEAR,1,GETDATE())),
('FLAT500','flat',500,10000,50,DATEADD(MONTH,3,GETDATE())),
('SAVE20','percent',20,20000,200,DATEADD(YEAR,1,GETDATE()));

PRINT 'ElectroMartDB setup complete!';
PRINT 'Admin login: admin / Admin@123';
PRINT 'User login:  ram@example.com / User@123';
GO
