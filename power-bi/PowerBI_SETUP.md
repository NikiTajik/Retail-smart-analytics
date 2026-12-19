# RetailSmart Power BI Project

Public source version of the original executive sales and profitability report, with report definitions and the semantic model retained.

## Contents
- RetailSmart_Executeive.pbip (original name preserved)
- RetailSmart_Executeive.Report/ (report design and visuals)
- RetailSmart_Executeive.SemanticModel/ (model, relationships, queries and measures)
- DAX_Measures.md and Data_Model.md (extracted documentation)

## Opening and refreshing
Extract the complete project, preserving relative folders, and open the PBIP file using a compatible Power BI Desktop version. The published source does not include the private data cache. All 20 PostgreSQL source expressions now point to the placeholder localhost:5432 / retailsmart_demo. Configure an authorized test PostgreSQL database with RetailSmart schema and synthetic data, update the source connections, enter your own credentials locally, and refresh the model. No live database is needed to inspect the source files and DAX.

This is a source-only project, not a standalone offline report. Opening and refresh have not been tested in Power BI Desktop after sanitization. All report layout and DAX formulas are preserved. Private local settings, cached data and backup directories are omitted. The original report project is unchanged.
