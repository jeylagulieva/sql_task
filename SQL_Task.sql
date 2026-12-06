CREATE DATABASE ECommerceDB;

USE ECommerceDB;

CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    StockCount INT NOT NULL CHECK (StockCount >= 0),
    CategoryId INT FOREIGN KEY REFERENCES Categories(Id),
    CreatedAt DATETIME2 DEFAULT SYSDATETIME()
);

CREATE TABLE Customers (
    Id INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Phone NVARCHAR(20),
    CreatedAt DATETIME2 DEFAULT SYSDATETIME()
);

CREATE TABLE Orders (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CustomerId INT FOREIGN KEY REFERENCES Customers(Id),
    OrderDate DATETIME2 DEFAULT SYSDATETIME(),
    [Status] NVARCHAR(30) NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0)
);

CREATE TABLE OrderItems (
    Id INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT FOREIGN KEY REFERENCES Orders(Id),
    ProductId INT FOREIGN KEY REFERENCES Products(Id),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice > 0)
);

CREATE TABLE Payments (
    Id INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT FOREIGN KEY REFERENCES Orders(Id) UNIQUE,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    PaymentDate DATETIME2 DEFAULT SYSDATETIME(),
    PaymentMethod NVARCHAR(30) NOT NULL,
    PaymentStatus NVARCHAR(30) NOT NULL
);

SELECT name FROM sys.tables;

INSERT INTO Categories (Name) VALUES
(N'Elektronika'),
(N'Geyim'),
(N'Kitablar'),
(N'Ev əşyaları'),
(N'İdman');

SELECT * FROM Categories;

INSERT INTO Products (Name, Price, StockCount, CategoryId) VALUES
(N'Laptop', 1500.00, 8, 1),
(N'Telefon', 900.00, 15, 1),
(N'Qulaqlıq', 45.00, 30, 1),
(N'Monitor', 320.00, 5, 1),
(N'Köynək', 25.00, 50, 2),
(N'Cins şalvar', 60.00, 40, 2),
(N'Kurtka', 120.00, 7, 2),
(N'Roman', 12.00, 100, 3),
(N'Lüğət', 18.00, 25, 3),
(N'Proqramlaşdırma kitabı', 35.00, 9, 3),
(N'Stul', 80.00, 20, 4),
(N'Masa', 150.00, 6, 4),
(N'Lampa', 22.00, 35, 4),
(N'Top', 15.00, 60, 5),
(N'Velosiped', 450.00, 3, 5);

SELECT * FROM Products;

INSERT INTO Customers (FirstName, LastName, Email, Phone) VALUES
(N'Əli', N'Məmmədov', N'ali.mammadov@gmail.com', N'+994501112233'),
(N'Leyla', N'Həsənova', N'leyla.hasanova@code.edu.az', N'+994552223344'),
(N'Murad', N'Quliyev', N'murad.quliyev@mail.ru', N'+994703334455'),
(N'Nigar', N'Əliyeva', N'nigar.aliyeva@gmail.com', NULL),
(N'Rauf', N'İsmayılov', N'rauf.ismayilov@code.edu.az', N'+994514445566');

SELECT * FROM Customers;

INSERT INTO Orders (CustomerId, OrderDate, [Status], TotalAmount) VALUES
(1, '2026-10-15', N'Delivered', 1590.00),
(1, '2026-11-20', N'Delivered', 135.00),
(2, '2026-11-25', N'Shipped', 59.00),
(3, '2026-09-10', N'Delivered', 945.00),
(4, '2026-12-01', N'Pending', 470.00),
(1, '2026-12-03', N'Pending', 350.00),
(2, '2026-10-05', N'Cancelled', 138.00),
(3, '2026-12-04', N'Processing', 150.00);


SELECT * FROM Orders;

INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice) VALUES
(1, 1, 1, 1500.00), (1, 3, 2, 45.00),
(2, 5, 3, 25.00),   (2, 6, 1, 60.00),
(3, 8, 2, 12.00),   (3, 10, 1, 35.00),
(4, 2, 1, 900.00),  (4, 3, 1, 45.00),
(5, 11, 4, 80.00),  (5, 12, 1, 150.00),
(6, 4, 1, 320.00),  (6, 14, 2, 15.00),
(7, 7, 1, 120.00),  (7, 9, 1, 18.00),
(8, 3, 3, 45.00),   (8, 14, 1, 15.00);

SELECT * FROM OrderItems;

INSERT INTO Payments (OrderId, Amount, PaymentDate, PaymentMethod, PaymentStatus) VALUES
(1, 1590.00, '2026-10-15', N'Card', N'Completed'),
(2, 135.00, '2026-11-20', N'Cash', N'Completed'),
(3, 59.00, '2026-11-25', N'Card', N'Completed'),
(4, 945.00, '2026-09-10', N'Card', N'Completed'),
(5, 470.00, '2026-12-01', N'Card', N'Pending'),
(7, 138.00, '2026-10-05', N'Card', N'Refunded');

SELECT * FROM Payments;

UPDATE Products SET Price = 1400 WHERE Id=1;

SELECT * FROM Products WHERE Id = 1;

UPDATE Customers SET Phone = '+994559998877' WHERE Id=4;

SELECT * FROM Customers WHERE Id = 4;

UPDATE Products SET StockCount = StockCount +10  WHERE Id=15;

SELECT * FROM Products WHERE Id = 15;

UPDATE Orders SET [Status]= 'Shipped' WHERE Id=5;

SELECT * FROM Orders WHERE Id = 5;

DELETE FROM Products WHERE Id=3;

SELECT * FROM OrderItems WHERE ProductId=3;

SELECT * FROM OrderItems WHERE ProductId=13;

DELETE FROM Products WHERE Id=13;


SELECT * FROM Products;

SELECT Name, Price FROM Products;

SELECT Name, Price FROM Products WHERE Price > 100;

SELECT Name, StockCount FROM Products WHERE StockCount < 10;

SELECT Name, Price FROM Products ORDER BY Price DESC;

SELECT Name FROM Products WHERE Name LIKE '%a%';

--Hər məhsulun adını, qiymətini və kateqoriya adını göstər
SELECT p.Name AS ProductName, p.Price, c.Name AS CategoryName
FROM Products p
JOIN Categories c ON p.CategoryId = c.Id;

SELECT c.Name AS CategoryName, COUNT(p.Id) AS ProductCount
FROM Categories c
JOIN Products p ON c.Id = p.CategoryId
GROUP BY c.Name;

SELECT c.FirstName, c.LastName, COUNT(o.Id) AS OrderCount
FROM Customers c
LEFT JOIN Orders o ON c.Id = o.CustomerId
GROUP BY c.FirstName, c.LastName;

--Hər sifarişin ID-sini, müştərinin adını və sifariş tarixini göstər. 
SELECT o.Id AS OrderId, c.FirstName, o.OrderDate AS OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerId = c.Id;

SELECT oi.OrderId, p.Name AS ProductName, oi.Quantity, oi.UnitPrice
FROM OrderItems oi
JOIN Products p ON oi.ProductId = p.Id
ORDER BY oi.OrderId;

SELECT TOP 1 c.FirstName, c.LastName, COUNT(o.Id) AS OrderCount
FROM Customers c
JOIN Orders o ON c.Id = o.CustomerId
GROUP BY c.FirstName, c.LastName
ORDER BY OrderCount DESC;

SELECT TOP 1 p.Name AS ProductName, SUM(oi.Quantity) AS TotalSold
FROM Products p
JOIN OrderItems oi ON p.Id = oi.ProductId
GROUP BY p.Name
ORDER BY TotalSold DESC;

SELECT o.Id AS OrderId, o.OrderDate, pay.Amount, pay.PaymentStatus
FROM Orders o
JOIN Payments pay ON o.Id = pay.OrderId
WHERE pay.PaymentStatus = 'Completed';

SELECT c.FirstName, c.LastName, c.Email
FROM Customers c
LEFT JOIN Orders o ON c.Id = o.CustomerId
WHERE o.Id IS NULL;

SELECT p.Name, p.Price, p.StockCount
FROM Products p
LEFT JOIN OrderItems oi ON p.Id = oi.ProductId
WHERE oi.Id IS NULL;

SELECT oi.OrderId, SUM(oi.Quantity * oi.UnitPrice) AS TotalAmount
FROM OrderItems oi
GROUP BY oi.OrderId;

SELECT Name, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products);

SELECT Id AS OrderId, CustomerId, OrderDate, [Status], TotalAmount
FROM Orders
WHERE OrderDate >= DATEADD(DAY, -30, GETDATE());

SELECT TOP 1 c.Name AS CategoryName, SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue
FROM Categories c
JOIN Products p ON c.Id = p.CategoryId
JOIN OrderItems oi ON p.Id = oi.ProductId
GROUP BY c.Name
ORDER BY TotalRevenue DESC;