-- for german customers find the total number of customers and the average score
ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'
AS
BEGIN
DECLARE @TotalCustomers INT, @AvgScore FLOAT;
-- Prepare and clean up data

IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
BEGIN
	PRINT('Updating Nulls to 0')
	UPDATE Sales.Customers
	SET Score =0
	WHERE Score IS NULL AND Country = @Country;
END

ELSE
BEGIN
	PRINT('No NULL Scores found')
END;

--Generating Reports
SELECT
@TotalCustomers = COUNT(*),
@AvgScore = AVG(Score)
FROM Sales.Customers
WHERE Country = @Country;

PRINT('Total Customers from' + @Country + ':' + CAST(@TotalCustomers AS NVARCHAR));
PRINT('Average Score from' +@Country + ':' + CAST(@AvgScore AS NVARCHAR));
-- find the number of orders and total sales
SELECT
COUNT(OrderID) TotalOrders,
SUM(Sales) TotalSales
FROM Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = @Country;
END
GO

EXEC GetCustomerSummary;
EXEC GetCustomerSummary @Country = 'Germany';