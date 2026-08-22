/* Using SalesDB, Retrieve a list of all orders, along with the related customer, product, and employee details
For each order, display:
- Order ID
- Customer name
- Product Name
- Sales amount
- Product price
- Salespreson's name
*/

USE SalesDB;

SELECT 
o.OrderID,
o.Sales,
c.FirstName AS CustomerFirstName,
c.LastName AS CustomerLastName,
p.Product AS ProductName,
p.Price,
e.FirstName AS EmployeeFirstName,
e.LastName AS EmployeeLastName
FROM sales.orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products as p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e
ON o.SalesPersonID = e.EmployeeID;

SELECT * FROM sales.Customers;

SELECT * FROM sales.Employees;

SELECT * FROM sales.Orders;

SELECT * FROM sales.OrdersArchive;

SELECT * FROM sales.Products;