-- list all indexes on a spefici table
sp_helpindex 'Sales.DBCustomers';

-- Monitorinf Index Usage
SELECT 
tbl.name AS TableName, 
idx.name as IndexName,
idx.type_desc AS IndexType,
idx.is_primary_key as IsPrimaryKey,
idx.is_unique as IsUnique,
idx.is_disabled AS IsDisabled,
s.user_seeks,
s.user_scans,
s.user_lookups,
s.user_updates,
COALESCE(s.last_user_seek,s.last_user_scan) LastUpdate
FROM sys.indexes idx
JOIN sys.tables tbl
on idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
ON s.object_id=idx.object_id
AND s.index_id = idx.index_id
ORDER BY tbl.name, idx.name;

SELECT * FROM sys.dm_db_index_usage_stats;