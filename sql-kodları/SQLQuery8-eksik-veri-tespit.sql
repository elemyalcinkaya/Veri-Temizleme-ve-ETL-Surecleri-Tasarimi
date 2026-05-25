-- Geçersiz adet
SELECT *
FROM dbo.RawOrders
WHERE TRY_CAST(Quantity AS INT) IS NULL
   OR TRY_CAST(Quantity AS INT) <= 0;
-- Geçersiz fiyat
SELECT *
FROM dbo.RawOrders
WHERE TRY_CAST(UnitPrice AS DECIMAL(10,2)) IS NULL
   OR TRY_CAST(UnitPrice AS DECIMAL(10,2)) <= 0;