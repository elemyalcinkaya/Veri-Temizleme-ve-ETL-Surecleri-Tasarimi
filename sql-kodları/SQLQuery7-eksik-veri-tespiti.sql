-- Hatalý email formatý
SELECT *
FROM dbo.RawOrders
WHERE Email IS NOT NULL
  AND Email NOT LIKE '%_@_%._%';