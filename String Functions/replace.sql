-- replace function
-- removes dases from a phone number
SELECT 
'123-456-7890',
REPLACE ('123-456-7890','-','') AS clean_phone;

-- replace file extence from txt to csv
SELECT
'report.txt',
REPLACE('report.txt','.txt','.csv') as new_file_name;