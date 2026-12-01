-- find top highest sales for each product
SELECT *
FROM(
SELECT
OrderID,
ProductID,
Sales,
ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) RankByProduct
FROM Sales.Orders)t
WHERE RankByProduct=1;

--find the lowest 2 customers based on their total sales
SELECT *
FROM(
SELECT
CustomerID,
SUM(Sales)TotalSales,
ROW_NUMBER() OVER(ORDER BY SUM(Sales)) RankCustomers
FROM Sales.Orders
GROUP BY CustomerID)t
WHERE RankCustomers <=2;

-- assign unique IDs to the rows of the orders Archive table
SELECT
ROW_NUMBER() OVER(ORDER BY OrderID,Orderdate)UniqueID,
*
FROM Sales.OrdersArchive;

-- identify duplicaye rows in the table ordersArchiveand return a clean result without any duplicates
SELECT *
FROM(
SELECT
ROW_NUMBER() OVER(PARTITION BY OrderID order by CreationTime DESC) rn,
*
FROM Sales.OrdersArchive)t
WHERE rn>1;