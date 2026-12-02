-- generate a sequence of nums from 1 to 20
WITH Series AS(
-- Anchor Query
SELECT
1 AS MyNumber
UNION ALL
--Recursive Query
SELECT
MyNumber + 1
FROM Series
WHERE MyNumber < 20)
--main query
SELECT *
FROM Series;


--Show the employee hierarchy by displaying each employee's level within the organization
WITH CTE_Emp_Hierarchy AS
(
--Anchor query
SELECT
EmployeeID,
FirstName,
ManagerID,
1 AS Level
FROM Sales.Employees
WHERE ManagerID IS NULL
UNION ALL
-- Recursive query
SELECT
e.EmployeeID,
e.FirstName,
e.ManagerID,
Level + 1
FROM Sales.Employees AS e
INNER JOIN CTE_Emp_Hierarchy ceh
ON e.ManagerID = ceh.EmployeeID
)
--Main query
SELECT
*
FROM CTE_Emp_Hierarchy;