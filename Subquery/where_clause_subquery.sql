-- find the products that have a price higher than the avg price of all products
-- subquery using > operator
SELECT
ProductID,
Price,
(SELECT AVG(Price) FROM Sales.Products) AvgPrice
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products);

-- subquery using IN operator
-- show the details of orders made by customers in Germany
SELECT
*
FROM Sales.Orders
WHERE CustomerID IN (
	SELECT
	CustomerID
	FROM Sales.Customers
	WHERE Country = 'Germany');

-- subquery using ANY operator
-- find female employees whose salaries are greater tha the salaries of any male employees

SELECT
EmployeeID,
FirstName,
Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND  Salary > ANY(SELECT Salary FROM Sales.Employees WHERE Gender = 'M');

-- find female employees whose salaries are greater than the salaries of all male employees
SELECT
EmployeeID,
FirstName,
Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND  Salary > ALL(SELECT Salary FROM Sales.Employees WHERE Gender = 'M');

-- where clause exists operator
-- show order details for customers in Germany

SELECT
*
FROM Sales.Orders o
WHERE EXISTS (
	SELECT
	*
	FROM Sales.Customers c
	WHERE Country = 'Germany'
	AND o.customerID = c.CustomerID);
