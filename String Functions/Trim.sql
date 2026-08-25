-- Trim removes space
-- find customers whose first name contains leading or trailing spaces
SELECT first_name
FROM customers
WHERE first_name != TRIM(first_name);

SELECT first_name,
	   len(first_name) AS len_name,
	   len(TRIM(first_name)) as len_trim_name,
	   len(first_name) - len(TRIM(first_name)) AS flag
FROM customers;