-- sort customers wirh nulls appearing last
SELECT 
CustomerID,
Score,
COALESCE(Score,99999999),
CASE WHEN Score IS NULL THEN 1 ELSE 0 END Flag
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END, Score