--USE AdventureWorks2019;
SELECT
*
INTO SalesCustomer_HP
FROM Sales.Customer;


SELECT
*
FROM SalesCustomer_HP
ORDER BY CustomerID;

SELECT
*
FROM SalesCustomer_HP
WHERE AccountNumber = 'AW00000001';

CREATE NONCLUSTERED INDEX idx_SalesCustomer_AN
ON SalesCustomer_HP (AccountNumber);

