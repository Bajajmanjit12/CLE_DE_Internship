USE RetailDW;

-- 1. Load Customer Dimension
-- Initial SCD Type 2 records

INSERT INTO DimCustomer
(
    CustomerID,
    FirstName,
    LastName,
    Email,
    City,
    State,
    StartDate,
    EndDate,
    IsCurrent
)
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    c.City,
    c.State,
    CAST('1900-01-01' AS DATE),
    CAST('9999-12-31' AS DATE),
    1
FROM RetailDataWarehouse.dbo.Customers c
WHERE NOT EXISTS
(
    SELECT 1
    FROM DimCustomer d
    WHERE d.CustomerID = c.CustomerID
      AND d.IsCurrent = 1
);
-- load product dimension
INSERT INTO DimProduct
(
    ProductID,
    ProductName,
    CategoryName,
    Price
)
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    p.Price
FROM RetailDataWarehouse.dbo.Products p
INNER JOIN RetailDataWarehouse.dbo.Categories c
    ON p.CategoryID = c.CategoryID
WHERE NOT EXISTS
(
    SELECT 1
    FROM DimProduct d
    WHERE d.ProductID = p.ProductID
);


-- load date dimension
INSERT INTO DimDate
(
    DateKey,
    FullDate,
    DayNumber,
    MonthNumber,
    MonthName,
    QuarterNumber,
    YearNumber
)
SELECT DISTINCT
    CONVERT(INT, CONVERT(CHAR(8), o.OrderDate, 112)),
    o.OrderDate,
    DAY(o.OrderDate),
    MONTH(o.OrderDate),
    DATENAME(MONTH, o.OrderDate),
    DATEPART(QUARTER, o.OrderDate),
    YEAR(o.OrderDate)
FROM RetailDataWarehouse.dbo.Orders o
WHERE NOT EXISTS
(
    SELECT 1
    FROM DimDate d
    WHERE d.FullDate = o.OrderDate
);
