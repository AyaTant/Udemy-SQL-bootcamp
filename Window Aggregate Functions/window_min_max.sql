-- find highest and lowest sales of all prders
-- fnd higherst and lowest sales for each product
SELECT
OrderID,
OrderDate,
ProductID,
Sales,
MAX(Sales) OVER() HighestSales,
MIN(Sales) OVER() LowestSales,
MAX(Sales) OVER(PARTITION BY ProductID) HighestSalesByProduct,
MIN(Sales) OVER(PARTITION BY ProductID) LowestSalesByProduct
FROM Sales.Orders;

-- show employess with highest salaries
SELECT 
*
FROM(
SELECT
*,
Max(Salary) OVER() HighestSalary
FROM Sales.Employees)t
WHERE Salary = HighestSalary;

-- calculate the deviation of each sale from both the minimum and maximum sales amounts
SELECT
OrderID,
OrderDate,
ProductID,
Sales,
MAX(Sales) OVER() HighestSales,
MIN(Sales) OVER() LowestSales,
Sales - MIN(Sales) OVER() DeviationFromMin,
MAX(Sales) OVER() - Sales DeviationFromMax
FROM Sales.Orders;