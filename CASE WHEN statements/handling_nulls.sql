-- Find the average scores of customers anf treat Nulls as 0
--Additionally provide details such as CustomerID and LastName

SELECT
CustomerID,
LastName,
Score,
CASE 
	WHEN Score IS NULL THEN 0
	ELSE Score
END ScoreClean,
AVG(CASE 
	WHEN Score IS NULL THEN 0
	ELSE Score
END) OVER() AvgScoreClean,
AVG(Score) OVER() AvgCustomer
FROM Sales.Customers;

-- Count how many times a customer has made an order with sales over 30
SELECT 
CustomerID,
SUM(CASE 
	WHEN Sales > 30 THEN 1
	ELSE 0
END) TotalOrdersHighSales,
COUNT(*) TotalOrders
FROM Sales.Orders
GROUP By CustomerID;