-- find the total number of orders
USE MyDatabase;

SELECT COUNT(*) AS total_nr_orders,
SUM(Sales) AS total_sales,
AVG(Sales) AS avg_sales,
MAX(Sales) AS highest_sales,
MIN(Sales) AS lowest_sales
FROM orders
GROUP BY customer_id;

