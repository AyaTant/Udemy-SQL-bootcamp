-- rank customers based on total sales per customer
-- find the total sales per customer
WITH CTE_Total_Sales AS
(
SELECT 
CustomerID,
SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID),

-- find the last order date for each customer
CTE_Last_Order AS(
SELECT
CustomerID,
MAX(OrderDate) AS Last_Order
FROM Sales.Orders
GROUP BY CustomerID
),
-- Rank customers based on total sales per customer
CTE_Customer_Rank AS
(
SELECT
	CustomerID,
	TotalSales,
	RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
	FROM CTE_Total_Sales
),
-- segment customers based on their total sales
CTE_Customer_Segments AS 
(
SELECT
	CustomerID,
	CASE WHEN TotalSales > 100 THEN 'High'
		 WHEN TotalSales > 50 THEN 'Medium'
		 ELSE 'Low'
	END CustomerSegments
FROM CTE_Total_Sales
)
-- main query
SELECT
c.customerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order,
ccr.CustomerRank,
ccs.CustomerSegments
FROM Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order clo
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Rank ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Segments as ccs
ON ccs.CustomerID = c.CustomerID