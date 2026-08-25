-- Display the full name of customers in a single field
-- by merging their first and last name
-- and add a 10 bonus points to each customer's score

SELECT 
CustomerID,
FirstName,
LastName,
FirstName + ' ' + COALESCE(LastName, '') AS FullName,
Score,
COALESCE(Score,0) +10 AS score_with_points
FROM Sales.Customers;