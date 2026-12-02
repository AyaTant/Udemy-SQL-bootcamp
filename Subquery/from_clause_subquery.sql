-- find the products that have a price higher than avg orice of all products
--USE SalesDB;
SELECT
*
FROM (
	-- subquery
	SELECT
	ProductID,
	Price,
	AVG(Price) OVER() AvgPrice
	FROM Sales.Products) t
WHERE price > AvgPrice;

-- Rank customers based on their total amount of sales
SELECT
*,
RANK() OVER(ORDER BY TotalSales DESC) CustomerRank
FROM
--subquery
	(SELECT
	CustomerID,
	SUM(Sales) TotalSales
	FROM Sales.Orders
	GROUP BY CustomerID)t; 

