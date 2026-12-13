--USE SalesDB;
-- FOR US customers find the total number of customers and the average score
CREATE PROCEDURE GetCustomerSummary AS
BEGIN
SELECT
COUNT(*) TotalCustomers,
AVG(Score) AvgScore
FROM Sales.Customers
WHERE Country = 'USA'
END;

EXEC GetCustomerSummary;




