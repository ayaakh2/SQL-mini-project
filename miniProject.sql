CREATE DATABASE ECommerceDB;

CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    UserName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    CategoryID INT NOT NULL,

    FOREIGN KEY (CategoryID)
    REFERENCES Category(CategoryID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (UserID)
    REFERENCES Users(UserID)
);

CREATE TABLE ProductList (
    ListID INT PRIMARY KEY IDENTITY(1,1),
    ProductID INT NOT NULL,
    OrderID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (ProductID)
    REFERENCES Product(ProductID),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    PaymentMethod VARCHAR(50),
    PaymentStatus VARCHAR(30),
    PaymentDate DATE,

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
);

CREATE TABLE Review (
    ReviewID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment VARCHAR(255),
    ReviewDate DATE,

    FOREIGN KEY (UserID)
    REFERENCES Users(UserID),

    FOREIGN KEY (ProductID)
    REFERENCES Product(ProductID)
);

CREATE TABLE Wishlist (
    WishlistID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    ProductID INT NOT NULL,

    FOREIGN KEY (UserID)
    REFERENCES Users(UserID),

    FOREIGN KEY (ProductID)
    REFERENCES Product(ProductID)
);

CREATE TABLE Cart (
    CartID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT DEFAULT 1,

    FOREIGN KEY (UserID)
    REFERENCES Users(UserID),

    FOREIGN KEY (ProductID)
    REFERENCES Product(ProductID)
);

ALTER TABLE Users
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE Cart
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE Payment
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE Product
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE ProductList
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE Orders
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE Review
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

ALTER TABLE Wishlist
ADD
IsDeleted BIT DEFAULT 0,
CreatedAt DATETIME DEFAULT GETDATE(),
UpdatedAt DATETIME NULL;

INSERT INTO Users (UserName, Phone, Address)
VALUES
('Aya Khallouf', '0791111111', 'Amman'),
('Ali Ahmad', '0792222222', 'Zarqa'),
('Sara Omar', '0793333333', 'Irbid'),
('Mahmoud Khaled', '0794444444', 'Amman'),
('Lina Yousef', '0795555555', 'Aqaba'),
('Ahmad Salem', '0796666666', 'Madaba');

INSERT INTO Category (Title, Description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Fashion', 'Clothing and fashion products'),
('Books', 'Books and educational materials'),
('Home', 'Home and kitchen products'),
('Sports', 'Sports equipment'),
('Beauty', 'Beauty and skincare products');

INSERT INTO Product
(ProductName, Description, Price, Stock, CategoryID)
VALUES
('Dell Laptop', 'Dell Inspiron 15', 850.00, 15, 1),
('Wireless Headphones', 'Noise Cancelling Headphones', 120.00, 30, 1),
('Cotton T-Shirt', '100% Cotton Black T-Shirt', 25.00, 50, 2),
('Programming Book', 'Learn JavaScript', 35.00, 40, 3),
('Football', 'Official Size 5 Football', 30.00, 20, 5),
('Face Cream', 'Daily Moisturizing Cream', 18.00, 25, 6);

INSERT INTO Orders
(UserID, OrderDate, TotalAmount)
VALUES
(1,'2026-07-20',970.00),
(2,'2026-07-21',25.00),
(3,'2026-07-21',35.00),
(4,'2026-07-22',120.00),
(5,'2026-07-22',30.00),
(6,'2026-07-23',18.00);

INSERT INTO ProductList
(ProductID, OrderID, Quantity, UnitPrice)
VALUES
(1,1,1,850.00),
(2,1,1,120.00),
(3,2,1,25.00),
(4,3,1,35.00),
(5,5,1,30.00),
(6,6,1,18.00);

INSERT INTO Payment
(OrderID, PaymentMethod, PaymentStatus, PaymentDate)
VALUES
(1,'Visa','Paid','2026-07-20'),
(2,'Cash','Paid','2026-07-21'),
(3,'MasterCard','Pending','2026-07-21'),
(4,'Visa','Paid','2026-07-22'),
(5,'PayPal','Paid','2026-07-22'),
(6,'Cash','Pending','2026-07-23');

INSERT INTO Review
(UserID, ProductID, Rating, Comment, ReviewDate)
VALUES
(1,1,5,'Excellent laptop with great performance.','2026-07-21'),
(2,3,4,'Good quality T-shirt.','2026-07-22'),
(3,4,5,'Very useful programming book.','2026-07-22'),
(4,2,3,'Average sound quality.','2026-07-23'),
(5,5,5,'Perfect football for training.','2026-07-23'),
(6,6,4,'Nice cream and affordable price.','2026-07-23');

INSERT INTO Wishlist
(UserID, ProductID)
VALUES
(1,4),
(1,5),
(2,1),
(3,2),
(4,6),
(5,3);

INSERT INTO Cart
(UserID, ProductID, Quantity)
VALUES
(1,2,1),
(2,4,2),
(3,1,1),
(4,5,3),
(5,6,1),
(6,3,2);

UPDATE Product SET Price = 180 WHERE ProductID = 2;

UPDATE Product SET IsDeleted = 1 WHERE ProductID=3;


UPDATE Product 
SET Price = 180, 
    UpdatedAt = GETDATE() 
WHERE ProductID = 2;

UPDATE Product 
SET IsDeleted = 1, 
    UpdatedAt = GETDATE() 
WHERE ProductID = 3;


--  Scenario 1: Orders Overview
SELECT 
    o.OrderID,
    u.UserName,
    u.Phone,
    u.Address,
    o.OrderDate,
    o.TotalAmount
FROM Orders o
INNER JOIN Users u ON o.UserID = u.UserID
WHERE o.IsDeleted = 0 AND u.IsDeleted = 0
ORDER BY o.OrderDate DESC;

--Scenario 2: Product Listing
SELECT 
    p.ProductID,
    p.ProductName,
    p.Price,
    p.Stock,
    c.Title AS CategoryName
FROM Product p
INNER JOIN Category c ON p.CategoryID = c.CategoryID
WHERE p.IsDeleted = 0
ORDER BY p.Price ASC;

 --Scenario 3: Product Ratings
SELECT 
    p.ProductID,
    p.ProductName,
    AVG(r.Rating) AS AvgRating
FROM Product p
INNER JOIN Review r ON p.ProductID = r.ProductID
WHERE p.IsDeleted = 0
GROUP BY p.ProductID, p.ProductName
ORDER BY AVG(r.Rating);

--  Scenario 4: Wishlist
SELECT p.ProductID,
p.ProductName
FROM Product p
INNER JOIN Wishlist w ON p.ProductID = w.ProductID
WHERE w.UserID=1 AND p.IsDeleted=0 AND w.IsDeleted =0

--  Scenario 5: Sales Analysis
SELECT u.UserName,
sum(o.TotalAmount)
FROM Users u INNER JOIN Orders o ON u.UserID =o.UserID
WHERE u.IsDeleted=0 AND o.IsDeleted=0
GROUP BY u.UserName;

--Scenario 6: Filtering
SELECT ProductID,
ProductName,
Price
FROM Product
WHERE Price BETWEEN 20 AND 40;

--Scenario 7: Recent Orders
SELECT TOP 5 
    OrderID,
    UserID,
    OrderDate,
    TotalAmount
FROM Orders
WHERE IsDeleted = 0
ORDER BY OrderDate DESC, OrderID DESC;


