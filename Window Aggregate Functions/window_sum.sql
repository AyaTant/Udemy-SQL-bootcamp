-- find total sales across all oders
-- and the total sales for each product
SELECT
OrderID,
OrderDate,
Sales,
ProductID,
SUM(Sales) OVER() TotalSales,
SUM(Sales) Over (PARTITION BY ProductID) SalesByProduct
FROM Sales.Orders;

-- find the precentage contribution of each product's sales to the total sales
SELECT
OrderID,
ProductID,
Sales,
SUM(Sales) OVER() TotalSales,
ROUND(CAST(Sales AS FLOAT) / SUM(Sales) OVER() *100,2) PercentageOfTotal
FROM Sales.Orders;