USE ETL_ECommerceDB;
GO

CREATE TABLE dbo.RawOrders (
    RawID INT IDENTITY(1,1) PRIMARY KEY,
    OrderNumber NVARCHAR(20),
    CustomerName NVARCHAR(100),
    Email NVARCHAR(100),
    City NVARCHAR(50),
    ProductCode NVARCHAR(20),
    ProductName NVARCHAR(100),
    Quantity NVARCHAR(10),
    UnitPrice NVARCHAR(20),
    OrderDate NVARCHAR(30)
);
GO