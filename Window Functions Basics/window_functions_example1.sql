-- find total sales across all orders
--USE SalesDB;
SELECT
SUM(Sales) TotalSales
FROM Sales.Orders;
-- find total sales for each product
SELECT
SUM(Sales) TotalSales
FROM Sales.Orders;
GROUP BY ProductID;

-- find total sales for each product additionally provide details such as orderid, order date
SELECT
	OrderID,
	OrderDate,
	ProductID,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProducts
FROM Sales.Orders;

-- find total sales across al, orders
SELECT
OrderID,
OrderDate,
SUM(Sales) OVER() TotalSales
FROM Sales.Orders;

-- find total sales across al, orders
SELECT
OrderID,
OrderDate,
SUM(Sales) OVER(Partition By ProductID) TotalSales
FROM Sales.Orders;