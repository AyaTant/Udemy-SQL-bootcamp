-- intersect returns only returns rows that are present in both tables
SELECT 
FirstName,
LastName
FROM Sales.Customers

INTERSECT

SELECT
FirstName,
LastName
FROM Sales.Employees