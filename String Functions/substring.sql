-- Substring functions
-- retrive a list of customer's first names after removing the first character
SELECT
first_name,
SUBSTRING(TRIM(first_name),2,len(first_name)) AS sub_name
FROM customers;