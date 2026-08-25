-- Return unique rews in the 1st table that are not in the 2nd table
-- Find employees who are not employees at the same time
SELECT 
FirstName,
LastName
FROM Sales.Customers

EXCEPT

SELECT
FirstName,
LastName
FROM Sales.Employees