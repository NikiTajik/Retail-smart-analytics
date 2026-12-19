-- RetailSmart Analytics | PostgreSQL schema reconstruction
-- Read-only checks; compare object counts against the project metadata export.

SELECT table_type, count(*) AS objects
FROM information_schema.tables
WHERE table_schema = 'retail'
GROUP BY table_type ORDER BY table_type;

SELECT count(*) AS base_table_columns
FROM information_schema.columns c
JOIN information_schema.tables t USING (table_schema, table_name)
WHERE c.table_schema = 'retail' AND t.table_type = 'BASE TABLE';

SELECT c.contype AS constraint_type, count(*) AS constraints
FROM pg_constraint c
JOIN pg_class t ON t.oid = c.conrelid
JOIN pg_namespace n ON n.oid = t.relnamespace
WHERE n.nspname = 'retail'
GROUP BY c.contype ORDER BY c.contype;

SELECT count(*) AS indexes
FROM pg_indexes WHERE schemaname = 'retail';

SELECT viewname
FROM pg_views WHERE schemaname = 'retail'
ORDER BY viewname;
