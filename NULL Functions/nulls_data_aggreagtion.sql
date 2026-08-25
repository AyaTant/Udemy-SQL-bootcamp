-- find the avg scores for customers
SELECT
CustomerID,
Score,
AVG(Score) OVER() AvgScores,
AVG(COALESCE(Score,0)) OVER() AvgScore2
FROM Sales.Customers;