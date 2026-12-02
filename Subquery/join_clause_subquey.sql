-- show all customer details and find the total orders for each customer

-- Main Query
SELECT
c.*,
o.TotalOrders
FROM Sales.Customers c
LEFT JOIN(
	SELECT
	CustomerID,
	Count(*) TotalOrders
	FROM Sales.Orders
	GROUP BY CustomerID) o
ON c.CustomerID = o.CustomerID;