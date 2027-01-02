# RetailSmart | End-to-End Retail & Supply Chain Analytics

An end-to-end analytics project simulating retail and supply chain operations, from procurement and inventory management to sales performance and AI-powered executive reporting.

![RetailSmart Ecosystem](RetailSmart%20retail%20supply%20chain%20ecosystem.png)

## Project Overview

RetailSmart uses Python to generate and validate simulated retail data, PostgreSQL to manage a relational data warehouse, and Power BI to analyze sales, profitability, and supplier performance.

The project integrates data engineering, dimensional modeling, data quality validation, business intelligence, and AI-powered analytics to support data-driven decision-making.

The solution addresses four key business questions:

- How are sales and profitability performing across stores and product categories?
- Which suppliers present operational and delivery risks?
- Which factors are associated with higher gross profit margins?
- Which product categories, store types, and provinces contribute the most to gross profit?

---

## Executive Analytics Dashboards

RetailSmart includes three interactive Power BI dashboards covering sales performance, supplier operations, and AI-powered profitability analysis.

The following images provide static previews of the interactive reports.

### Sales & Profitability Analytics

An interactive dashboard designed to monitor revenue growth, gross profitability, customer spending, store performance, and product category profitability.

![Sales and Profitability Dashboard](power-bi/Sales-Profitability-Dashboard.png)

#### Key Analytical Areas

- Revenue and profitability analysis
- Year-over-year sales growth
- Monthly revenue trends
- Store performance comparison
- Product category performance
- Transaction and sales volume
- Gross profit margin analysis

#### Key Business Insights — 2026

| Performance Indicator | Result |
|---|---:|
| Total Net Sales | $76.63M |
| Total Gross Profit | $20.18M |
| Gross Profit Margin | 26.34% |
| Total Units Sold | 839K |
| Average Transaction Value | $9.41K |
| Total Transactions | 8K |

The simulated data highlights substantial differences in revenue contribution and profitability across product categories.

---

### Supplier Performance & Risk Analytics

An interactive dashboard designed to evaluate procurement performance, supplier reliability, order fulfillment, and supply chain operational risks.

![Supplier Performance & Risk Analytics](power-bi/Supplier%20Performance%20%26%20risk%20Analytics2.jpg)

#### Key Analytical Areas

- Supplier procurement spending
- On-time delivery performance
- Average delivery delays
- Order fulfillment performance
- Outstanding order quantities
- Shipping cost variance
- Supplier risk identification

#### Key Business Insights — All Available Years

| Performance Indicator | Result |
|---|---:|
| Total Suppliers | 200 |
| Total Purchase Cost | $684.57M |
| On-Time Delivery Rate | 30.02% |
| Average Delivery Delay | 50.77 Hours |
| Order Fulfillment Rate | 98.43% |
| Outstanding Quantity | 177K |

The analysis highlights a significant gap between order fulfillment and delivery reliability, identifying opportunities to investigate supplier delays and procurement risks.

[Explore Supplier Performance & Risk Business Insights](Business-Insights/Supplier-Performance-Insights.md)

---

### AI & Executive Insights

This dashboard uses Power BI's built-in AI capabilities to identify profitability drivers, explore gross profit distribution, and support executive decision-making.

![AI & Executive Insights](power-bi/AI%20%26%20Executive%20Insights.jpg)

#### AI-Powered Features

- Key Influencers analysis
- AI-assisted Decomposition Tree
- Profitability driver identification
- Interactive year filtering
- Executive KPI monitoring
- Strategic business recommendations

#### Key Influencers Analysis

Power BI's Key Influencers visual evaluates the relationship between gross profit margin and explanatory factors, including product category, province, and store type.

The analysis identifies product categories associated with higher gross profit margins.

| Product Category | Estimated Margin Difference |
|---|---:|
| Grocery | +3.87 pp |
| Clothing | +3.73 pp |
| Personal Care | +3.66 pp |
| Electronics | +3.52 pp |
| Household | +3.33 pp |

*Results reflect the 2026 dashboard selection. Percentage points (pp) represent estimated statistical associations. Causality has not been established.*

#### Gross Profit Decomposition

The Decomposition Tree enables interactive exploration of gross profit across multiple business dimensions.

| Analysis Level | Leading Segment | Gross Profit |
|---|---|---:|
| Overall | Total Business | $20.18M |
| Product Category | Electronics | $14.86M |
| Store Type within Electronics | Supermarket | $8.06M |
| Province within Supermarket Electronics | Ontario | $2.60M |

#### Key Business Insights — 2026

- Electronics generated 73.6% of total gross profit.
- Supermarkets contributed 54.2% of electronics gross profit.
- Ontario and Saskatchewan accounted for 60.8% of supermarket electronics gross profit.
- Grocery showed the strongest positive association with gross profit margin among the identified influencers.
- The concentration of gross profit in Electronics highlights a potential business risk.

#### Strategic Recommendations

| Business Finding | Recommended Action |
|---|---|
| High profit concentration in Electronics | Evaluate opportunities to diversify gross profit across product categories |
| Strong Grocery margin performance | Assess opportunities to optimize product assortment and promotions |
| Geographic profit concentration | Investigate regional demand and store-level performance |
| Low-margin product categories | Review pricing, procurement costs, and promotional strategies |
| Supplier delivery delays | Review supplier performance agreements and delivery processes |
---

## AI Executive Copilot (`ai-copilot/`)

An evidence-grounded reporting layer built on top of the RetailSmart KPI snapshot to automate executive memos without sending raw warehouse tables to an LLM:

- **Input contract:** `ai-copilot/sample-outputs/kpi-context-2026.json` (aggregated KPIs and risk metrics rather than raw transaction rows).
- **Generation:** `ai-copilot/generate-memo.py` calls the Gemini API when `GEMINI_API_KEY` is set, and falls back to a deterministic offline memo when offline or unauthenticated.
- **Verification:** `ai-copilot/verify-memo.py` checks that core KPI figures in `ai-copilot/sample-outputs/executive-memo-2026.md` reconcile with the JSON context.

---

[Explore Power BI Documentation](power-bi/) for the semantic model, DAX measures, table relationships, and dashboard setup.

---

## Project Highlights

| Metric | Result |
|---|---:|
| Relational Database Tables | 20 |
| Data Warehouse Records | 150,000+ |
| Python Notebooks | 8 |
| SQL Business Views | 13 |
| Power BI Dashboards | 3 |
| AI-Powered Visuals | 2 |
| Fact Tables | 8 |
| Dimension Tables | 11 |
| Bridge Tables | 1 |
| Semantic Model Relationships | 38 |

### Technical Capabilities

- Relational database design
- Dimensional data modeling
- End-to-end ETL pipelines
- SQL business views
- Referential integrity validation
- Data quality and reconciliation checks
- DAX measures and calculated KPIs
- Interactive dashboard development
- AI-powered business analysis
- Executive reporting and data storytelling



---

## Technology Stack

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-E5A00D?style=for-the-badge)
![Google Colab](https://img.shields.io/badge/Google_Colab-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)
![Aiven](https://img.shields.io/badge/Aiven-FF3554?style=for-the-badge)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)
| Gemini API | Evidence-grounded executive memo generation from aggregated KPI JSON |


| Technology | Application |
|---|---|
| Python | Data generation, transformation, ETL and validation |
| PostgreSQL | Relational database and data warehouse |
| SQL | Business views, queries and data analysis |
| Power BI | Interactive dashboards and business intelligence |
| DAX | KPI calculations and time intelligence |
| Power BI AI Visuals | Key Influencers and Decomposition Tree analysis |
| Google Colab | Python development and notebook execution |
| Aiven | Cloud-hosted PostgreSQL database |
| GitHub | Version control and project documentation |

---

## Project Architecture

```mermaid
flowchart LR
    A[Simulated Retail Data] --> B[Python ETL]
    B --> C[PostgreSQL Data Warehouse]
    C --> D[Data Quality and Validation]
    D --> E[Power BI Semantic Model]
    E --> F[DAX Measures and KPIs]
    F --> G[Interactive Dashboards]
    G --> H[AI-Powered Insights]
    H --> I[Business Recommendations]

    style A fill:#64748b,color:#fff
    style B fill:#3776AB,color:#fff
    style C fill:#4169E1,color:#fff
    style D fill:#0f766e,color:#fff
    style E fill:#F2C811,color:#000
    style F fill:#d97706,color:#fff
    style G fill:#7c3aed,color:#fff
    style H fill:#0891b2,color:#fff
    style I fill:#15803d,color:#fff
```

---

## Power BI Semantic Model

RetailSmart uses a dimensional data model consisting of 8 fact tables, 11 dimension tables, and 1 bridge table.

The Power BI semantic model contains 38 business relationships, including 32 active and 6 inactive relationships.

| Model Component | Count |
|---|---:|
| Fact Tables | 8 |
| Dimension Tables | 11 |
| Bridge Tables | 1 |
| Active Relationships | 32 |
| Inactive Relationships | 6 |
| Total Business Relationships | 38 |

### Table Relationship Matrix

![RetailSmart Relationship Map](power-bi/RetailSmart_Relationship_Map.png)

### Detailed Entity Relationship Diagram (ERD)

![RetailSmart Semantic Model ERD](power-bi/RetailSmart_Semantic_Model_ERD.png)

---

## Business KPIs

### Sales & Profitability

| Business Metric | Analytical Purpose |
|---|---|
| Total Net Sales | Revenue performance |
| Total Gross Profit | Business profitability |
| Gross Profit Margin | Profitability relative to net sales |
| Average Transaction Value | Customer spending |
| Total Units Sold | Sales volume |
| Total Transactions | Transaction activity |
| Year-over-Year Sales Growth | Revenue growth trends |
| Discount Rate | Discounting performance |

### Supplier & Supply Chain Performance

| Business Metric | Analytical Purpose |
|---|---|
| Total Suppliers | Supplier network size |
| Total Purchase Cost | Procurement expenditure |
| On-Time Delivery Rate | Supplier delivery reliability |
| Average Delivery Delay | Logistics delay monitoring |
| Order Fulfillment Rate | Procurement fulfillment |
| Outstanding Quantity | Unfulfilled order exposure |
| Shipping Cost Variance | Transportation cost monitoring |

---

## Business Areas

- Product and Supplier Management
- Procurement and Purchase Orders
- Transportation and Inbound Shipments
- Warehouse Operations
- Inventory and Store Replenishment
- Sales, Returns and Profitability
- Supplier Performance and Risk Analytics
- Data Quality and Validation
- AI-Powered Executive Analytics

---

## Repository Structure



| Folder | Description |
|---|---|
| [Python](python/) | Data generation, ETL and validation |
| [SQL](sql/) | Database schema, constraints and analytical views |
| [Power BI](power-bi/) | Dashboards, semantic model and DAX measures |
| [Business Insights](Business-Insights/) | Business findings and analytical recommendations |


---

## Skills Demonstrated

### Data Engineering

- ETL pipeline development
- Relational database design
- Data transformation and integration
- Data validation and reconciliation

### Business Intelligence

- Power BI dashboard development
- Dimensional modeling
- DAX and time intelligence
- KPI design and performance monitoring
- Interactive data visualization

### Business Analytics

- Retail profitability analysis
- Supplier performance evaluation
- Procurement and supply chain analytics
- AI-assisted diagnostic analysis
- Data storytelling
- Strategic recommendations

---

## Future Enhancements

- Demand forecasting and predictive analytics
- Inventory optimization and stockout analysis
- Supplier risk scoring
- Automated data refresh
- Dynamic executive insights using DAX

---

## Data Privacy

This project uses simulated retail and supply chain data for educational and portfolio purposes.

All business findings and recommendations are based on the simulated dataset and are intended to demonstrate analytical techniques and business intelligence capabilities.

---

## Author

**Niki Tajik**

Data & BI Analyst | Business Intelligence | Retail & Supply Chain Analytics

[GitHub Profile](https://github.com/NikiTajik) | [LinkedIn](https://www.linkedin.com/in/nikitajik/)
