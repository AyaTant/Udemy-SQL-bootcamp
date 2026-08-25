-- rank each order based on their sales from the highest to the lowest
SELECT
OrderID,
OrderDate,
Sales,
RANK () OVER(ORDER BY Sales DESC) RankSales
FROM Sales.Orders;