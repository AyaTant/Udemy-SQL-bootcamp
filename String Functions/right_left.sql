-- left and right functions
SELECT first_name,
LEFT(TRIM(first_name),2) as firs_2_char,
RIGHT(first_name,2) as last_2_char
FROM customers;