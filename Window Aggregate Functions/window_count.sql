 -- find the total number of orders
 -- Additionally provide details such as order id and order date
SELECT 
OrderID,
OrderDate,
COUNT(*) OVER()TotalOrders,
COUNT(*) OVER(PARTITION BY CustomerID) OrderByCustomers
FROM Sales.Orders;

-- FIND the total number of customer and provide all customer details
SELECT
*,
COUNT(*) OVER() TotalCustomers,
COUNT(Score) OVER() TotalScores,
COUNT(Country) Over() TotalCountries
FROM Sales.Customers;

-- check if the table orders has any duplicates
SELECT
OrderID,
COUNT(*) OVER(PARTITION BY OrderID) CheckPK
FROM Sales.Orders;

SELECT *
FROM(
SELECT
OrderID,
COUNT(*) OVER(PARTITION BY OrderID) CheckPK
FROM Sales.OrdersArchive)t
WHERE CheckPK> 1;