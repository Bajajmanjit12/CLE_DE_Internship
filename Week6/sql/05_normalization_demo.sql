USE RetailDataWarehouse;

-- 1. Check the Customers table
SELECT *
FROM Customers;

-- 2. Check the Products table with Categories
SELECT
    p.ProductID,
    p.ProductName,
    p.Price,
    c.CategoryID,
    c.CategoryName
FROM Products p
INNER JOIN Categories c
    ON p.CategoryID = c.CategoryID;

-- 3. Check Orders with Customers
SELECT
    o.OrderID,
    o.OrderDate,
    c.CustomerID,
    c.FirstName,
    c.LastName
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID;

-- 4. Check OrderItems with Products
SELECT
    oi.OrderID,
    oi.ProductID,
    p.ProductName,
    oi.Quantity,
    oi.UnitPrice
FROM OrderItems oi
INNER JOIN Products p
    ON oi.ProductID = p.ProductID;
