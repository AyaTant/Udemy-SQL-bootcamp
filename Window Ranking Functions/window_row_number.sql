-- rank orders based on sales from highest to lowest
SELECT
OrderID,
ProductID,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) SalesRank_ROW
FROM Sales.Orders;