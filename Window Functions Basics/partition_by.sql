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

SELECT
OrderID,
OrderDate,
Sales,
OrderStatus,
SUM(Sales) OVER() TotalSales,
SUM(Sales) OVER(Partition By ProductID) TotalSalesByProduct,
SUM(Sales) OVER(Partition By ProductID, OrderStatus) TotalSalesByProductAndStatus
FROM Sales.Orders;