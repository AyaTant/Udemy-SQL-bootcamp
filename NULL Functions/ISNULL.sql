--identify custimers with no scores
SELECT *
FROM Sales.Customers
WHERE Score IS NULL;

-- All customers with scores
SELECT *
FROM Sales.Customers
WHERE Score IS NOT NULL;

-- list all customers whi have not placed any orders
SELECT 
c.*,
o.OrderID
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;

