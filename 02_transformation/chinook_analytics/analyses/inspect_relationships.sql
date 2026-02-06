/* ANALYSIS: Metadata Discovery
   Purpose: Map Parent-Child relationships to build the dbt Staging layer.
*/

-- 1. THE SPECIFIC SEARCH
-- Use this to see: "Who does this table point to?"
SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'Chinook'   -- your database name
    AND TABLE_NAME = 'Employee'; -- the table you want to check


-- 2. THE GLOBAL MAP
-- Use this to build your entire dbt DAG mental model.
SELECT 
    CONCAT(REFERENCED_TABLE_NAME, ' - ', REFERENCED_COLUMN_NAME) AS Parent,
    CONCAT(TABLE_NAME, ' - ', COLUMN_NAME) AS Child,
    CONSTRAINT_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'Chinook'   -- your database name
    AND REFERENCED_TABLE_NAME IS NOT NULL;
