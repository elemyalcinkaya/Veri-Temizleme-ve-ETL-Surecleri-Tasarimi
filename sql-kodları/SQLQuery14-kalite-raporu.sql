SELECT 
    (SELECT COUNT(*) FROM dbo.RawOrders) AS TotalRawRecords,
    (SELECT COUNT(*) FROM dbo.CleanOrders) AS TotalCleanRecords,
    (SELECT COUNT(*) FROM dbo.RawOrders) - (SELECT COUNT(*) FROM dbo.CleanOrders) AS RemovedInvalidOrDuplicateRecords;