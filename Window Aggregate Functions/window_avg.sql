-- find the average sales across all orders
-- find the average sales for each product
--USE SalesDB;
SELECT
OrderID,
OrderDate,
Sales,
AVG(Sales) OVER() AvgSales,
AVG(Sales) OVER(PARTITION BY ProductID) AvgSalesByProduct
FROM Sales.Orders;

-- find average score of customers
SELECT
CustomerID,
LastName,
Score,
COALESCE(Score,0) CustomerScore,
AVG(Score) Over() AvgScore,
AVG(COALESCE(Score,0)) OVER() AvgScoreWithoutNull
FROM Sales.Customers;

-- find all orders where sales are higher than the avg sales across all orders
SELECT 
*
FROM(
SELECT
OrderID,
ProductID,
Sales,
AVG(Sales) OVER() AvgSales
FROM Sales.Orders)t
WHERE Sales > AvgSales;