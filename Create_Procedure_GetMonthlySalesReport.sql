CREATE PROCEDURE GetMonthlySalesReport
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        FORMAT(SaleDate, 'yyyy-MM') AS SalesMonth,
        COUNT(*) AS TotalOrders,
        SUM(Quantity * UnitPrice) AS TotalRevenue,
        AVG(Quantity * UnitPrice) AS AvgOrderValue
    FROM Sales
    WHERE SaleDate BETWEEN @StartDate AND @EndDate
    GROUP BY FORMAT(SaleDate, 'yyyy-MM')
    ORDER BY SalesMonth;
END;
