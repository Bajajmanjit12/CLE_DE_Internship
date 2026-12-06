USE RetailDW;

INSERT INTO FactSales
(
    CustomerKey,
    ProductKey,
    DateKey,
    OrderID,
    Quantity,
    UnitPrice,
    SalesAmount
)
SELECT
    dc.CustomerKey,
    dp.ProductKey,
    dd.DateKey,
    o.OrderID,
    oi.Quantity,
    oi.UnitPrice,
    oi.Quantity * oi.UnitPrice AS SalesAmount
FROM RetailDataWarehouse.dbo.Orders o

INNER JOIN RetailDataWarehouse.dbo.OrderItems oi
    ON o.OrderID = oi.OrderID

INNER JOIN DimCustomer dc
    ON o.CustomerID = dc.CustomerID
    AND dc.IsCurrent = 1

INNER JOIN DimProduct dp
    ON oi.ProductID = dp.ProductID

INNER JOIN DimDate dd
    ON o.OrderDate = dd.FullDate;

SELECT *
FROM FactSales
ORDER BY SalesKey;
GO

-- Calculate total sales
SELECT
    SUM(SalesAmount) AS TotalSales,
    SUM(Quantity) AS TotalQuantity,
    COUNT(*) AS TotalOrderLines
FROM FactSales;

-- Sales analysis by product
SELECT
    dp.ProductName,
    SUM(fs.Quantity) AS TotalQuantitySold,
    SUM(fs.SalesAmount) AS TotalRevenue
FROM FactSales fs
INNER JOIN DimProduct dp
    ON fs.ProductKey = dp.ProductKey
GROUP BY dp.ProductName
ORDER BY TotalRevenue DESC;
