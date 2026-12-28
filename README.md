# RetailSmart | End-to-End Retail & Supply Chain Analytics

An end-to-end analytics project simulating retail and supply chain operations, from procurement and inventory management to sales performance and executive reporting.

![RetailSmart Ecosystem](RetailSmart%20retail%20supply%20chain%20ecosystem.png)

## Project Overview

RetailSmart demonstrates how raw retail data can be transformed into structured, reliable, and actionable business insights using Python, PostgreSQL, and Power BI.

The project integrates data engineering, dimensional modeling, data quality validation, and business intelligence to support data-driven decision-making.



## Executive Analytics Dashboards

RetailSmart provides executive-level visibility into retail 
performance, profitability, procurement, and supply chain risks.

### Sales & Profitability Analytics

An interactive dashboard designed to monitor revenue growth, 
gross profitability, customer spending, store performance, 
and product category profitability.

![Sales and Profitability Dashboard](power-bi/Sales-Profitability-Dashboard.png)

**Key Analytical Areas:**

- Revenue and profitability
- Year-over-year sales growth
- Store performance
- Product category performance
- Transaction and sales volume
- Gross profit margin



---

### Supplier Performance & Risk Analytics

An interactive dashboard designed to evaluate procurement 
performance, supplier reliability, order fulfillment, 
and supply chain operational risks.

![Supplier Performance & Risk Analytics](power-bi/Supplier%20Performance%20%26%20risk%20Analytics2.jpg)

**Key Analytical Areas:**

- Supplier procurement spending
- On-time delivery performance
- Average delivery delays
- Order fulfillment performance
- Outstanding order quantities
- Shipping cost variance
- Supplier risk identification

[Explore Supplier Performance & Risk Business Insights](Business-Insights/Supplier-Performance-Insights.md)

---

[Explore Power BI Documentation](power-bi/) for the semantic 
model, DAX measures, table relationships, and dashboard setup.
### 3. AI & Executive Insights

This dashboard uses Power BI's AI-powered visuals to identify
profitability drivers and explore gross profit distribution
across product categories, store types, and provinces.

#### Key Features
- AI-powered Key Influencers analysis
- Interactive Decomposition Tree
- Year-over-year sales growth tracking
- Executive KPIs and strategic recommendations

#### Key Business Insights — 2026
- Electronics generated 73.6% of total gross profit.
- Supermarkets contributed 54.2% of electronics gross profit.
- Ontario and Saskatchewan accounted for 60.8% of supermarket electronics gross profit.
- Grocery showed the strongest positive association with gross profit margin.

#### Dashboard Preview

![AI & Executive Insights](power-bi/AI%20%26%20Executive%20Insights.jpg)

## Project Highlights

| Metric | Result |
|---|---:|
| Relational Database Tables | 20 |
| Data Warehouse Records | 150,000+ |
| Python Notebooks | 8 |
| SQL Business Views | 13 |

- Dimensional data modeling
- End-to-end ETL pipelines
- Referential integrity and reconciliation checks
- Executive KPI monitoring and profitability analysis

## Technology Stack

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-E5A00D?style=for-the-badge)
![Google Colab](https://img.shields.io/badge/Google_Colab-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)
![Aiven](https://img.shields.io/badge/Aiven_Cloud-FF3554?style=for-the-badge)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

## Project Architecture

```mermaid
flowchart LR
    A[Simulated Retail Data] --> B[Python ETL]
    B --> C[PostgreSQL Data Warehouse]
    C --> D[Data Quality & Validation]
    D --> E[Power BI Semantic Model]
    E --> F[DAX Measures & KPIs]
    F --> G[Executive Dashboard]
    G --> H[Business Insights]

    style A fill:#64748b,color:#fff
    style B fill:#3776AB,color:#fff
    style C fill:#4169E1,color:#fff
    style D fill:#0f766e,color:#fff
    style E fill:#F2C811,color:#000
    style F fill:#d97706,color:#fff
    style G fill:#7c3aed,color:#fff
    style H fill:#15803d,color:#fff
```

## Power BI Semantic Model

RetailSmart uses a dimensional data model consisting of 8 fact tables, 11 dimension tables, and 1 bridge table.

The Power BI semantic model contains 38 business relationships, including 32 active and 6 inactive relationships.

### Table Relationship Matrix

![RetailSmart Relationship Map](power-bi/RetailSmart_Relationship_Map.png)

### Detailed Entity Relationship Diagram (ERD)

![RetailSmart Semantic Model ERD](power-bi/RetailSmart_Semantic_Model_ERD.png)


## Business KPIs

| Business Metric | Analytical Purpose |
|---|---|
| Total Net Sales | Revenue performance |
| Total Gross Profit | Business profitability |
| Gross Profit Margin | Profit efficiency |
| Average Transaction Value | Customer spending |
| Total Units Sold | Sales volume |
| Total Transactions | Transaction activity |
| Year-over-Year Sales Growth | Performance trends |

## Business Areas

- Product and Supplier Management
- Procurement and Purchase Orders
- Transportation and Inbound Shipments
- Warehouse Operations
- Inventory and Store Replenishment
- Sales, Returns and Profitability
- Data Quality and Validation

## Repository Structure

| Folder | Description |
|---|---|
| [Python](python/) | Data generation, ETL and validation |
| [SQL](sql/) | Database schema, constraints and analytical views |
| [Power BI](power-bi/) | Dashboard, semantic model and DAX measures |

## Data Privacy

This project uses simulated retail data for educational and portfolio purposes. Public-facing project files use placeholder database connection settings.

## Author

**Niki Tajik**

Data & BI Analyst | Business Intelligence | Retail & Supply Chain Analytics

[GitHub Profile](https://github.com/NikiTajik) | [LinkedIn](https://www.linkedin.com/in/nikitajik/)
