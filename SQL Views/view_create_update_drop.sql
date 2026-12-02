IF OBJECT_ID ('Sales.V_Monthly_Summary','V') IS NOT NULL
    DROP VIEW Sales.V_Monthly_Summary;
GO

CREATE VIEW Sales.V_Monthly_Summary AS
(
SELECT
        DATEADD(month, DATEDIFF(month, 0, OrderDate), 0) AS OrderMonth,
        SUM(Sales) AS TotalSales,
        COUNT(OrderID) TotalOrders,
        SUM(Quantity) TotalQuantities
    FROM Sales.Orders
    GROUP BY DATEADD(month, DATEDIFF(month, 0, OrderDate), 0)
)

SELECT 
*
FROM Sales.V_Monthly_Summary;

SELECT 
OrderMonth,
TotalSales,
SUM(TotalSales) OVER(ORDER BY OrderMonth) AS RunningTotal
FROM Sales.V_Monthly_Summary;

--DROP VIEW V_Monthly_Summary;