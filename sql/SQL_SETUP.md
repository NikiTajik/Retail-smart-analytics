# RetailSmart — PostgreSQL schema scripts

These scripts reconstruct the analytical schema from four catalog CSV exports obtained from the project's live PostgreSQL database on December 18, 2026 (Eastern Time). No credentials, connection settings or row-level data are included.

## Execution order

Run files 01 through 07 in numerical order **only in a new, empty test database**. Files 01–06 create database objects. File 07 is read-only. Populate the schema with appropriate synthetic data separately before expecting meaningful analytics results.

| Object | Expected count |
| --- | ---: |
| Base tables (11 dimensions, 8 facts, 1 bridge) | 20 |
| Base table columns | 229 |
| Views | 13 |
| Total columns including views | 401 |
| Primary keys | 20 |
| Foreign keys | 39 |
| Unique constraints | 22 |
| Check constraints | 37 |
| Not-null constraints | 163 |
| Indexes (including 42 PK/unique backing indexes) | 44 |

## Scope and limitations

This is a reconstructed logical schema, not a full pg_dump backup. Original table/column definitions, exported constraint expressions and view definitions are preserved where present in the input metadata. The original export did not include identity sequence settings, generated-column storage mode, timestamp precision, owner/ACL details, table storage settings or view options. Identity sequence defaults, default timestamp precision and STORED generated columns are used. Named not-null constraints are targeted at PostgreSQL 18, the source version. Constraint-backed indexes are recreated by their constraints rather than duplicated.

The scripts were checked against the supplied metadata for object counts, foreign-key/unique grouping and view dependency order, but have not been executed on a PostgreSQL server. Validate on a fresh test database before use. Historical source data and audit results are not reproduced merely by running this schema.
