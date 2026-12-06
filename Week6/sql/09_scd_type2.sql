USE RetailDW;

BEGIN TRANSACTION;

DECLARE @EffectiveDate DATE = '2026-11-30';

-- Step 1: Expire the old customer record
UPDATE DimCustomer
SET
    EndDate = DATEADD(DAY, -1, @EffectiveDate),
    IsCurrent = 0
WHERE CustomerID = 1
  AND IsCurrent = 1
  AND City <> 'Pune';

-- Step 2: Insert the new customer version
IF NOT EXISTS (
    SELECT 1
    FROM DimCustomer
    WHERE CustomerID = 1
      AND IsCurrent = 1
      AND City = 'Pune'
)
BEGIN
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
        CustomerID,
        FirstName,
        LastName,
        Email,
        'Pune',
        State,
        @EffectiveDate,
        '9999-12-31',
        1
    FROM DimCustomer
    WHERE CustomerID = 1
      AND IsCurrent = 0
      AND EndDate = DATEADD(DAY, -1, @EffectiveDate);
END;

COMMIT TRANSACTION;


SELECT
    CustomerKey,
    CustomerID,
    FirstName,
    LastName,
    City,
    StartDate,
    EndDate,
    IsCurrent
FROM DimCustomer
WHERE CustomerID = 1
ORDER BY StartDate;
GO
