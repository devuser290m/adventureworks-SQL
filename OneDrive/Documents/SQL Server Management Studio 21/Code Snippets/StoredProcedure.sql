USE AdventureWorks2022

CREATE PROCEDURE usp_proceduracoloane
@SchemaName NVARCHAR(128) = NULL,
@TableName NVARCHAR(128) = NULL,
@DataType NVARCHAR(128) = NULL
AS
BEGIN
SELECT 
DB_NAME() AS DatabaseName,
DB_ID() AS DataBaseID,
s.name AS SchemaName,
s.schema_id AS SchemaID,
t.name AS TableName,
t.object_id AS TableID,
QUOTENAME(DB_Name()) + '.' + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) AS FullTableName,
c.name AS ColumnName,
c.column_id AS ColumnID,
typ.name AS DataType,
c.max_length AS DataLength
FROM sys.columns AS c
INNER JOIN sys.tables as t
ON c.object_id = t.object_id
INNER JOIN sys.schemas AS s
ON t.schema_id = s.schema_id
INNER JOIN sys.types AS typ
ON c.user_type_id = typ.user_type_id
WHERE
(@SchemaName IS NULL OR s.name = @SchemaName)
AND 
(@TableName IS NULL OR t.name = @TableName)
AND
(@DataType IS NULL OR typ.name = @DataType)
AND typ.name IN (
SELECT name FROM sys.types
WHERE name IN ('geography', 'geometry', 'xml', 'hierarchyid', 'sql_variant', 'uniqueidentifier')
)
ORDER BY t.name, s.name, c.column_id;
END;


EXEC usp_proceduracoloane;