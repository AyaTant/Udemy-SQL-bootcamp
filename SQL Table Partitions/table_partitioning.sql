-- Create a partition functions

CREATE PARTITION FUNCTION PartitionYear(DATE)
AS RANGE LEFT FOR VALUES('2023-12-31','2024-12-31','2025-12-31');

SELECT
name, 
function_id,
type,
type_desc,
boundary_value_on_right
FROM sys.partition_functions;

-- CREATE FILE GROUPS
ALTER DATABASE SalesDB ADD FILEGROUP FG_2023;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026;

ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2023;

SELECT
*
FROM sys.filegroups
WHERE type='FG';


-- add .ndf files to each filegroup
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2023, --LOGICAL NAME
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\P_2023.ndf'

) TO FILEGROUP FG_2023;

-- add .ndf files to each filegroup
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2024, --LOGICAL NAME
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\P_2024.ndf'

) TO FILEGROUP FG_2024;

-- add .ndf files to each filegroup
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2025, --LOGICAL NAME
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\P_2025.ndf'

) TO FILEGROUP FG_2025;
-- add .ndf files to each filegroup
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2026, --LOGICAL NAME
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS\MSSQL\DATA\P_2026.ndf'

) TO FILEGROUP FG_2026;

SELECT
fg.name AS FileGroupName,
mf.name AS LogicalFileName,
mf.physical_name AS PhysicalFilePath,
mf.size / 128 AS SizeInMb
FROM
	sys.filegroups fg
JOIN 
	sys.master_files mf ON fg.data_space_id = mf.data_space_id
WHERE 
	mf.database_id = DB_ID('SalesDB');

-- create partition scheme
CREATE PARTITION SCHEME SchemePartitionByYear
AS PARTITION PartitionYear
TO (FG_2023,FG_2024,FG_2025,FG_2026);

-- create the partitioned table
CREATE TABLE Sales.Orders_Partitioned
(
	OrderID INT,
	OrderDate DATE,
	Sales INT
) ON SchemePartitionByYear (OrderDate);

-- Insert Data into the partitioned table
INSERT INTO Sales.Orders_Partitioned VALUES (1,'2023-05-15',100);
INSERT INTO Sales.Orders_Partitioned VALUES (2,'2024-07-20',100);
INSERT INTO Sales.Orders_Partitioned VALUES (3,'2025-12-31',20);
INSERT INTO Sales.Orders_Partitioned VALUES (3,'2026-01-01',50);
SELECT * FROM Sales.Orders_Partitioned;

-- checking if our record has been inserted in the right partition
SELECT
	p.partition_number AS PartitionNumber,
	f.name AS PartitionFileGroup,
	p.rows AS NumberOfRows
FROM sys.partitions p
JOIN sys.destination_data_spaces dds ON p.partition_number = dds.destination_id
JOIN sys.filegroups f ON dds.data_space_id = f.data_space_id
WHERE OBJECT_NAME (p.object_id) = 'Orders_Partitioned';