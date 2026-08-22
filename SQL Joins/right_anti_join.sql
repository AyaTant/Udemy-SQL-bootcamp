-- right anti join
-- get all orders without matching customers
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- using left join
SELECT *
FROM orders as o
LEFT JOIN customers as c
ON o.customer_id = c.id
WHERE c.id IS NULL;
