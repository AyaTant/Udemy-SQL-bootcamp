-- provide a view for the EU Sales Team that combines details from all tables and excludes data related to the USA
CREATE VIEW Sales.V_Order_Details_EU AS(
	SELECT
	o.OrderID,
	o.OrderDate,
	o.Sales,
	o.Quantity,
	p.Product,
	p.Category,
	COALESCE(c.FirstName, '') + ' ' + COALESCE(c.LastName,'') CustomerName,
	c.Country CustomerCountry,
	COALESCE(e.FirstName,'') + ' ' + COALESCE(e.LastName,'') SalesName,
	e.Department
	FROM Sales.Orders o
	LEFT JOIN Sales.Products p
	on p.ProductID = o.ProductID
	LEFT JOIN Sales.Customers c
	on o.CustomerID = c.CustomerID
	LEFT JOIN Sales.Employees e
	ON e.EmployeeID = o.SalesPersonID
	WHERE c.Country != 'USA');

SELECT
*
FROM Sales.V_Order_Details_EU;