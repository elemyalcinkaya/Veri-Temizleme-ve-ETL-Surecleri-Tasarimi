-- Temiz tabloya veri aktarýlýyor
INSERT INTO dbo.CleanOrders
(
    OrderNumber,
    CustomerName,
    Email,
    City,
    ProductCode,
    ProductName,
    Quantity,
    UnitPrice,
    TotalAmount,
    OrderDate
)

SELECT

    -- Sipariþ numarasý
    OrderNumber,

    -- Boþluklar temizleniyor
    LTRIM(RTRIM(CustomerName)) AS CustomerName,

    -- Email küçük harfe çevriliyor
    LOWER(LTRIM(RTRIM(Email))) AS Email,

    -- Þehir isimleri standart hale getiriliyor
    CASE
        WHEN City IN ('Ank.', 'Ank', 'ANKARA', 'Ankara') THEN 'Ankara'
        WHEN City IN ('Istanbul', 'Ýstanbul', 'ISTANBUL') THEN 'Ýstanbul'
        WHEN City IN ('Izmir', 'Ýzmir', 'Izmýr') THEN 'Ýzmir'
        ELSE City
    END AS City,

    -- Ürün kodu düzenleniyor
    UPPER(LTRIM(RTRIM(ProductCode))) AS ProductCode,

    -- Ürün adý düzenleniyor
    LTRIM(RTRIM(ProductName)) AS ProductName,

    -- Adet sayýya çevriliyor
    TRY_CAST(Quantity AS INT) AS Quantity,

    -- Fiyat decimal'e çevriliyor
    TRY_CAST(UnitPrice AS DECIMAL(10,2)) AS UnitPrice,

    -- Toplam tutar hesaplanýyor
    TRY_CAST(Quantity AS INT)
    *
    TRY_CAST(UnitPrice AS DECIMAL(10,2))
    AS TotalAmount,

    -- Tarih formatý düzenleniyor
    TRY_CONVERT(DATE, OrderDate) AS OrderDate

FROM
(
    -- Duplicate kayýtlarý bulmak için sýra numarasý veriliyor
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY OrderNumber
               ORDER BY RawID
           ) AS rn

    FROM dbo.RawOrders

) AS R

WHERE

    -- Ayný sipariþin ilk kaydý alýnýyor
    rn = 1

    -- Boþ sipariþ numarasý alýnmýyor
    AND OrderNumber IS NOT NULL

    -- Boþ müþteri adý alýnmýyor
    AND CustomerName IS NOT NULL

    -- Sadece boþluk olan isimler alýnmýyor
    AND LTRIM(RTRIM(CustomerName)) <> ''

    -- Email boþ olamaz
    AND Email IS NOT NULL

    -- Email formatý kontrol ediliyor
    AND Email LIKE '%_@_%._%'

    -- Þehir boþ olamaz
    AND City IS NOT NULL

    -- Adet 0'dan büyük olmalý
    AND TRY_CAST(Quantity AS INT) > 0

    -- Fiyat 0'dan büyük olmalý
    AND TRY_CAST(UnitPrice AS DECIMAL(10,2)) > 0

    -- Tarih geçerli olmalý
    AND TRY_CONVERT(DATE, OrderDate) IS NOT NULL;

GO