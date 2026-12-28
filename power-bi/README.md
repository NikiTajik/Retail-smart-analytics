# RetailSmart | Power BI Dashboards

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-E5A00D?style=for-the-badge)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)

## Overview

This directory contains the Power BI reporting and business intelligence components of the RetailSmart analytics project.

The dashboards transform retail and supply chain data into business insights through interactive visualizations, dimensional modeling, DAX measures, time intelligence, and AI-powered analytics.

## Dashboard Portfolio

| Dashboard | Analytical Focus |
|---|---|
| [Sales & Profitability Analytics](#1-sales--profitability-analytics) | Revenue, profitability and sales performance |
| [Supplier Performance & Risk Analytics](#2-supplier-performance--risk-analytics) | Procurement, delivery and supplier reliability |
| [AI & Executive Insights](#3-ai--executive-insights) | Profitability drivers and strategic decision-making |

---

## 1. Sales & Profitability Analytics

### Business Objective

Monitor retail sales performance, evaluate profitability, identify revenue trends, and compare performance across stores and product categories.

### Dashboard Preview

![Sales and Profitability Dashboard](Sales-Profitability-Dashboard.png)

### Key Performance Indicators

| KPI | 2026 Result |
|---|---:|
| Total Net Sales | $76.63M |
| Total Gross Profit | $20.18M |
| Gross Profit Margin | 26.34% |
| Average Transaction Value | $9.41K |
| Total Units Sold | 839K |
| Total Transactions | 8K |

### Key Features

- Monthly revenue trend analysis
- Year-over-year sales comparison
- Store performance analysis
- Product category profitability
- Gross profit margin monitoring
- Interactive year, store and category filters

### Business Questions

- Which stores generate the highest revenue?
- Which product categories deliver the strongest margins?
- How does monthly revenue compare with the previous year?
- How does transaction value vary across the business?

### Business Value

Supports revenue monitoring, product assortment decisions, profitability evaluation, and retail performance management.

---

## 2. Supplier Performance & Risk Analytics

### Business Objective

Evaluate supplier reliability, procurement spending, delivery performance, and operational risks across the supply chain.

### Dashboard Preview

![Supplier Performance and Risk Analytics](Supplier%20Performance%20%26%20risk%20Analytics2.jpg)

### Key Performance Indicators

| KPI | All Available Years |
|---|---:|
| Total Suppliers | 200 |
| Total Purchase Cost | $684.57M |
| On-Time Delivery Rate | 30.02% |
| Average Delivery Delay | 50.77 Hours |
| Order Fulfillment Rate | 98.43% |
| Outstanding Quantity | 177K |

### Key Features

- Supplier procurement expenditure analysis
- Supplier delivery performance ranking
- Order fulfillment monitoring
- Outstanding purchase order analysis
- Shipping cost variance tracking
- Supplier performance comparison
- Interactive supplier, warehouse and year filters

### Key Business Findings

- The overall order fulfillment rate reached 98.43%.
- The on-time delivery rate was 30.02%.
- Average delivery delays exceeded 50 hours.
- Approximately 177,000 units remained outstanding.

### Strategic Recommendations

- Investigate suppliers with recurring delivery delays.
- Review supplier service-level agreements.
- Monitor outstanding purchase orders.
- Evaluate alternative sourcing opportunities.
- Investigate unexpected shipping cost variances.

### Business Value

Supports procurement planning, supplier performance management, operational risk assessment, and supply chain reliability.

[Explore Detailed Supplier Business Insights](../Business-Insights/Supplier-Performance-Insights.md)

---

## 3. AI & Executive Insights

### Business Objective

Identify profitability drivers, investigate gross profit concentration, and translate analytical findings into strategic business recommendations.

### Dashboard Preview

![AI and Executive Insights](AI%20%26%20Executive%20Insights.jpg)

### AI-Powered Analytics

This dashboard incorporates two built-in Power BI AI visuals to support diagnostic analysis and executive decision-making.

| AI Visual | Analytical Purpose |
|---|---|
| Key Influencers | Identify factors associated with higher or lower gross profit margins |
| Decomposition Tree | Explore gross profit across multiple business dimensions |

### Key Influencers Analysis

The Key Influencers visual analyzes the relationship between gross profit margin and selected business dimensions.

#### Target Metric

- Gross Profit Margin %

#### Explanatory Factors

- Product Category
- Province
- Store Type

#### Key Findings — 2026

| Product Category | Estimated Margin Difference |
|---|---:|
| Grocery | +3.87 pp |
| Clothing | +3.73 pp |
| Personal Care | +3.66 pp |
| Electronics | +3.52 pp |
| Household | +3.33 pp |

Grocery showed the strongest positive association with gross profit margin among the identified influencers.

*Percentage points (pp) represent estimated statistical associations. These results do not establish causality.*

### AI-Assisted Decomposition Tree

The Decomposition Tree enables multidimensional exploration of gross profit through interactive drill-down analysis.

#### Profitability Analysis Path

```mermaid
flowchart LR
    A[Total Gross Profit: $20.18M]
    B[Electronics: $14.86M]
    C[Supermarket: $8.06M]
    D[Ontario: $2.60M]

    A --> B
    B --> C
    C --> D

    style A fill:#1B344D,color:#fff
    style B fill:#0891b2,color:#fff
    style C fill:#0f766e,color:#fff
    style D fill:#15803d,color:#fff
```

### Gross Profit Breakdown — 2026

| Analysis Level | Leading Segment | Gross Profit |
|---|---|---:|
| Overall Business | All Categories | $20.18M |
| Product Category | Electronics | $14.86M |
| Electronics by Store Type | Supermarket | $8.06M |
| Supermarket Electronics by Province | Ontario | $2.60M |

### Geographic Profitability Analysis

Gross profit generated by Electronics within Supermarkets.

| Province | Gross Profit |
|---|---:|
| Ontario | $2.60M |
| Saskatchewan | $2.30M |
| Quebec | $1.13M |
| Nova Scotia | $1.08M |
| British Columbia | $943K |

### Key Business Insights

- Electronics accounted for 73.6% of total gross profit.
- Supermarkets contributed 54.2% of electronics gross profit.
- Ontario and Saskatchewan generated 60.8% of supermarket electronics gross profit.
- Grocery demonstrated the strongest positive association with gross profit margin.
- Gross profit concentration in Electronics represents a potential business risk.

### Strategic Recommendations

| Business Finding | Recommended Action |
|---|---|
| Electronics profit concentration | Evaluate diversification opportunities across product categories |
| Strong Grocery margins | Investigate opportunities to optimize product assortment |
| Geographic profit concentration | Evaluate regional demand and inventory allocation |
| Low-margin categories | Review pricing, purchasing costs and promotional strategies |
| Store-type performance differences | Compare profitability per store and sales productivity |

### Business Value

Supports executive decision-making, profitability optimization, risk identification, and product portfolio management.

---

## Power BI Semantic Model

The dashboards are supported by a dimensional data model integrating retail sales, procurement, inventory, suppliers, and warehouse operations.

### Model Statistics

| Component | Count |
|---|---:|
| Fact Tables | 8 |
| Dimension Tables | 11 |
| Bridge Tables | 1 |
| Active Business Relationships | 32 |
| Inactive Business Relationships | 6 |
| Total Business Relationships | 38 |

### Table Relationship Map

![RetailSmart Relationship Map](RetailSmart_Relationship_Map.png)

### Entity Relationship Diagram

![RetailSmart Semantic Model ERD](RetailSmart_Semantic_Model_ERD.png)

---

## DAX Measures & Calculations

DAX measures support dynamic KPI calculations, profitability analysis, operational performance monitoring, and time intelligence.

### Sales & Profitability Measures

- Total Gross Sales
- Total Net Sales
- Total Cost
- Total Gross Profit
- Gross Profit Margin %
- Total Transactions
- Average Transaction Value
- Total Units Sold
- Total Discount
- Discount Rate %
- Net Sales LY
- Sales Growth YoY %

### Supplier Performance Measures

- Total Suppliers
- Total Purchase Cost
- Order Fulfillment Rate
- On-Time Delivery Rate
- Average Delivery Delay
- Average Delivery Delay (Hours)
- Outstanding Quantity
- Total Shipping Cost Variance

### Example DAX Measures

#### Total Net Sales

```dax
Total Net Sales =
SUM('retail fact_sales'[net_sales])
```

#### Gross Profit Margin

```dax
Gross Profit Margin % =
DIVIDE(
    [Total Gross Profit],
    [Total Net Sales],
    0
)
```

#### Average Transaction Value

```dax
Average Transaction Value =
DIVIDE(
    [Total Net Sales],
    [Total Transactions],
    0
)
```

#### Order Fulfillment Rate

```dax
Order Fulfillment Rate =
DIVIDE(
    SUM('retail fact_purchase_order'[received_quantity]),
    SUM('retail fact_purchase_order'[ordered_quantity])
)
```

[View DAX Measures Documentation](DAX_Measures.md)

---

## Technical Documentation

| Resource | Description |
|---|---|
| [DAX Measures](DAX_Measures.md) | Business calculations and KPI definitions |
| [Data Model](Data_Model.md) | Dimensional modeling and table relationships |
| [Power BI Setup](PowerBI_SETUP.md) | Configuration and setup instructions |
| [Relationship Map](RetailSmart_Relationship_Map.png) | Overview of table relationships |
| [Semantic Model ERD](RetailSmart_Semantic_Model_ERD.png) | Detailed semantic model diagram |

---

## Power BI Project Files

| File or Directory | Description |
|---|---|
| [Power BI Project](RetailSmart_Executeive.pbip) | Power BI Desktop project entry point |
| [Report Definition](RetailSmart_Executeive.Report/) | Report layouts, pages and visual configurations |
| [Semantic Model](RetailSmart_Executeive.SemanticModel/) | Tables, relationships, measures and model definitions |

Dashboard screenshots represent the published portfolio previews. The available Power BI source files may reflect an earlier development version.

---

## Tools & Technologies

| Technology | Purpose |
|---|---|
| Power BI Desktop | Dashboard development and visualization |
| DAX | Business calculations and time intelligence |
| Power Query | Data transformation and preparation |
| PostgreSQL | Retail data warehouse |
| Power BI AI Visuals | Diagnostic and exploratory analytics |
| GitHub | Version control and documentation |

---

## Analytical Skills Demonstrated

- Business Intelligence Development
- Data Visualization
- Dimensional Data Modeling
- DAX and Time Intelligence
- Retail Sales Analytics
- Supply Chain Analytics
- Supplier Performance Management
- AI-Assisted Diagnostic Analysis
- Executive KPI Reporting
- Data Storytelling
- Strategic Business Analysis

---

## Future Enhancements

- Demand forecasting
- Inventory optimization
- Supplier risk scoring
- Stockout and replenishment analysis
- Dynamic executive insights using DAX
- Automated data refresh

---

## Data Disclaimer

This project uses simulated retail and supply chain data for educational and portfolio purposes.

Dashboard results and business recommendations demonstrate analytical methods applied to a simulated business environment.

---

## Author

**Niki Tajik**

Data & BI Analyst | Business Intelligence | Retail & Supply Chain Analytics

[GitHub Profile](https://github.com/NikiTajik) | [LinkedIn](https://www.linkedin.com/in/nikitajik/)

---

[Back to Main Repository](../README.md)

