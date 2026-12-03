SELECT
*
INTO Sales.DBCustomers
FROM Sales.Customers;

CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers (CustomerID);

CREATE CLUSTERED INDEX idx_DBCustomers_FirstName
ON Sales.DBCustomers (FirstName);

DROP INDEX idx_DBCustomers_CustomerID on Sales.DBCustomers;

SELECT
*
FROM Sales.DBCustomers
WHERE LastName = 'Brown';

CREATE NONCLUSTERED INDEX idx_DBCustomers_LasName
ON Sales.DBCustomers (LastName);

-- composite index
SELECT
*
FROM Sales.DBCustomers
WHERE Country = 'USA' AND Score > 500;

CREATE INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers(Country,Score);