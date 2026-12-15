USE RetailDataWarehouse;

-- to display each order along with the customer's name.
SELECT
    o.OrderID,
    c.FirstName,
    c.LastName,
    o.OrderDate,
    o.OrderStatus
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID;

-- This query combines four tables to show what each customer purchased
SELECT
    o.OrderID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    p.ProductName,
    cat.CategoryName,
    oi.Quantity,
    oi.UnitPrice,
    oi.Quantity * oi.UnitPrice AS TotalAmount
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID
INNER JOIN OrderItems oi
    ON o.OrderID = oi.OrderID
INNER JOIN Products p
    ON oi.ProductID = p.ProductID
INNER JOIN Categories cat
    ON p.CategoryID = cat.CategoryID
ORDER BY o.OrderID;

-- GROUP BY — Total sales by customer
SELECT
    c.CustomerID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    SUM(oi.Quantity * oi.UnitPrice) AS TotalSales
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderItems oi
    ON o.OrderID = oi.OrderID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSales DESC;