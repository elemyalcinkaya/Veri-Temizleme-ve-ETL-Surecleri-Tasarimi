SELECT 'Missing Required Field' AS ProblemType, COUNT(*) AS RecordCount
FROM dbo.RawOrders
WHERE CustomerName IS NULL OR LTRIM(RTRIM(CustomerName)) = ''
   OR Email IS NULL
   OR City IS NULL

UNION ALL

SELECT 'Invalid Email', COUNT(*)
FROM dbo.RawOrders
WHERE Email IS NOT NULL
  AND Email NOT LIKE '%_@_%._%'

UNION ALL

SELECT 'Invalid Quantity', COUNT(*)
FROM dbo.RawOrders
WHERE TRY_CAST(Quantity AS INT) IS NULL
   OR TRY_CAST(Quantity AS INT) <= 0

UNION ALL

SELECT 'Invalid Unit Price', COUNT(*)
FROM dbo.RawOrders
WHERE TRY_CAST(UnitPrice AS DECIMAL(10,2)) IS NULL
   OR TRY_CAST(UnitPrice AS DECIMAL(10,2)) <= 0

UNION ALL

SELECT 'Invalid Order Date', COUNT(*)
FROM dbo.RawOrders
WHERE TRY_CONVERT(DATE, OrderDate) IS NULL

UNION ALL

SELECT 'Duplicate Order Number', COUNT(*)
FROM (
    SELECT OrderNumber
    FROM dbo.RawOrders
    GROUP BY OrderNumber
    HAVING COUNT(*) > 1
) AS D;