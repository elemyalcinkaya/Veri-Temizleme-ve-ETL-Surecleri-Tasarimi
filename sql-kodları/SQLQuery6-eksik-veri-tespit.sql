-- Eksik müþteri adý, email veya þehir
SELECT *
FROM dbo.RawOrders
WHERE CustomerName IS NULL OR LTRIM(RTRIM(CustomerName)) = ''
   OR Email IS NULL
   OR City IS NULL;