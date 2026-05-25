-- Geçersiz tarih
SELECT *
FROM dbo.RawOrders
WHERE TRY_CONVERT(DATE, OrderDate) IS NULL;
-- Tekrar eden sipariþ numarasý
SELECT OrderNumber, COUNT(*) AS DuplicateCount
FROM dbo.RawOrders
GROUP BY OrderNumber
HAVING COUNT(*) > 1;