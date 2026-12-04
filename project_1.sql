CREATE DATABASE ShopDB;

USE ShopDB;


-- create table 1 Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

-- insert data
INSERT INTO Customers
(CustomerID, Name, Email, Address)
VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Rahul', 'rahul@gmail.com', 'Delhi'),
(3, 'Amit', 'amit@gmail.com', 'Mumbai'),
(4, 'Priya', 'priya@gmail.com', 'Surat'),
(5, 'Alice', 'alice2@gmail.com', 'Vadodara');

-- retrieve all customers
SELECT * FROM Customers;


-- update address
UPDATE Customers
SET Address = 'Chandkheda'
WHERE CustomerID = 2;

-- delete a customer
DELETE FROM Customers
WHERE CustomerID = 4;


-- Display Customers Whose Name Is Alice
SELECT *
FROM Customers
WHERE Name = 'Alice';


-- Table 2 Orders Table

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-12-01', 15000),
(102, 2, '2026-12-02', 25000),
(103, 3, '2026-12-02', 10000),
(104, 1, '2026-12-03', 5000),
(105, 5, '2026-12-04', 30000);

-- Retrieve all orders made by a specific customer
SELECT *
FROM Orders
WHERE CustomerID = 1;

-- Update an order's total amount
UPDATE Orders
SET TotalAmount = 20000
WHERE OrderID = 101;

-- Delete an order using its OrderID
DELETE FROM Orders
WHERE OrderID = 110;

-- Retrieve orders placed in the last 30 days
SELECT *
FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
AND OrderDate <= CURDATE();

-- Retrieve highest, lowest and average order amount
SELECT
    MAX(TotalAmount) AS Highest_Order,
    MIN(TotalAmount) AS Lowest_Order,
    AVG(TotalAmount) AS Average_Order
FROM Orders;



-- Table 3 Products Table

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products
(ProductID, ProductName, Price, Stock)
VALUES
(1, 'Keyboard', 800, 20),
(2, 'Mouse', 500, 30),
(3, 'Monitor', 12000, 10),
(4, 'Headphones', 1500, 0),
(5, 'USB Cable', 250, 50);

-- Retrieve all products sorted by price in descending order
SELECT *
FROM Products
ORDER BY Price DESC;

-- Update the price of a specific product
UPDATE Products
SET Price = 1000
WHERE ProductID = 1;

-- Delete a product if it's out of stock
DELETE FROM Products
WHERE Stock = 0;

-- for ignore safe update
SET SQL_SAFE_UPDATES = 0;

-- Retrieve products whose price is between ₹500 and ₹2,000
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Retrieve the most expensive and cheapest product using MAX() and MIN() 
SELECT
    MAX(Price) AS Highest_Price,
    MIN(Price) AS Lowest_Price
FROM Products;

-- To retrieve the complete product details:
SELECT *
FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
   OR Price = (SELECT MIN(Price) FROM Products);
   
   
-- Table 4 OrderDetails Table

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 1, 2, 2000),
(2, 101, 2, 3, 1500),
(3, 102, 3, 1, 12000),
(4, 103, 4, 2, 3000),
(5, 104, 1, 5, 5000);

SELECT *
FROM OrderDetails
WHERE OrderID = 101;

-- Calculate total revenue generated from all orders using SUM()
SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

-- Retrieve the top 3 most ordered products
SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS Total_Quantity
FROM Products AS p
INNER JOIN OrderDetails AS od
ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;

-- Count how many times a specific product has been sold using COUNT()
SELECT
    ProductID,
    COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 1
GROUP BY ProductID;


