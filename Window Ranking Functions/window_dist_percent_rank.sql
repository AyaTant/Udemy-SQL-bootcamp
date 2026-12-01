-- find the products that fall within the highest 40% of prices
SELECT
*
FROM(
SELECT
Product,
Price,
CUME_DIST() OVER(ORDER BY Price DESC) DistRank
FROM Sales.Products)t
WHERE DistRank <=0.4;

SELECT
*
FROM(
SELECT
Product,
Price,
PERCENT_RANK() OVER(ORDER BY Price DESC) DistRank
FROM Sales.Products)t
WHERE DistRank <=0.4;