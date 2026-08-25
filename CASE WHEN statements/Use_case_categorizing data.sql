/*
Generate a report showing the total sales for each category:
- High: if the sales higher than 50
- Medui,: if the sales between 20 and 50
- Low: if the sales equal or lower than 20
Sort from higherst to lowest
*/
SELECT 
Category,
SUM(Sales) AS TotalSales
FROM (
SELECT
OrderID,
Sales,
CASE 
	WHEN Sales > 50 THEN 'High'
	WHEN Sales > 20 THEN 'Meduim'
	ELSE 'low'
END Category
FROM Sales.Orders)t
GROUP BY Category
ORDER BY TotalSales DESC;