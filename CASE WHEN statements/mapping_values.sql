-- Retrive employee details with gender displayed as full text
SELECT
EmployeeID,
FirstName,
LastName,
Gender,
CASE
	WHEN Gender = 'F' Then 'Female'
	WHEN Gender = 'M' Then 'Male'
	ELSE 'Not Available'
END GenderFullText
FROM Sales.Employees;

--Retrieve custimer details using abbriviated country code
SELECT
CustomerID,
FirstName,
LastName,
Country,
CASE
	WHEN Country = 'Germany' THEN'DE'
	WHEN Country = 'USA' THEN 'US'
	ELSE 'n/a'
END CountryAbbr
FROM Sales.Customers;
