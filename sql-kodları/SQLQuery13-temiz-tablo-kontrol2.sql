-- Temiz tabloda hatalý adet veya fiyat kaldý mý?
SELECT *
FROM dbo.CleanOrders
WHERE Quantity <= 0 OR UnitPrice <= 0;
-- Þehirler standart hale gelmiþ mi?
SELECT DISTINCT City
FROM dbo.CleanOrders;
-- Ürün kodlarý standart hale gelmiþ mi?
SELECT DISTINCT ProductCode
FROM dbo.CleanOrders;