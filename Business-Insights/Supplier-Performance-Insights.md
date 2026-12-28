# Supplier Performance & Risk Analytics

## 1. Business Objective

This interactive Power BI dashboard evaluates supplier performance across the RetailSmart supply chain to identify procurement inefficiencies, delivery risks, outstanding orders, and opportunities for operational improvement.

The objective is to transform procurement data into actionable business insights that support supplier management and strategic decision-making.

## 2. Dashboard Preview

![Supplier Performance & Risk Analytics](https://raw.githubusercontent.com/NikiTajik/Retail-smart-analytics/main/power-bi/Supplier%20Performance%20%26%20risk%20Analytics2.jpg)
## 3. Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Suppliers | 200 |
| Total Purchase Cost | $684.57M |
| On-Time Delivery Rate | 30.02% |
| Average Delivery Delay | 50.77 Hours |
| Order Fulfillment Rate | 98.43% |
| Outstanding Quantity | 177K Units |
| Total Shipping Cost Variance | $383,823.24 |

## 4. Key Business Insights

Click on each insight below to expand the details:

<details>
<summary><b>4.1. Poor Delivery Reliability</b></summary>
<br>

Despite a strong order fulfillment rate of 98.43%, only 30.02% of deliveries are completed on time.

This indicates that suppliers generally fulfill orders, but delivery reliability remains a significant operational challenge.

Potential business risks include:
- Inventory shortages
- Stockouts
- Disrupted replenishment schedules
- Increased operational costs
- Reduced customer satisfaction

</details>

<details>
<summary><b>4.2. Supplier Spending Concentration</b></summary>
<br>

Shea Group and Williamson and Sons represent the two largest suppliers by purchase cost.

| Supplier | Purchase Cost |
|---|---:|
| Shea Group | $47.30M |
| Williamson and Sons | $39.92M |

Together, these suppliers account for approximately 12.74% of total procurement spending.

Their high purchasing volumes make their operational performance particularly important to RetailSmart.

</details>

<details>
<summary><b>4.3. Outstanding Order Risk</b></summary>
<br>

Approximately 177,000 units remain outstanding.

The suppliers with the highest outstanding quantities include:

| Supplier | Outstanding Quantity |
|---|---:|
| Shea Group | 7,200 |
| Williamson and Sons | 6,400 |
| Lopez, Robinson and Washington | 5,640 |
| Armstrong-Andrews | 5,550 |
| Callahan and Sons | 5,450 |

These five suppliers account for 30,240 outstanding units, approximately 17.1% of the total.

High outstanding quantities may create inventory availability and replenishment risks.

</details>

<details>
<summary><b>4.4. High-Risk Supplier Identification</b></summary>
<br>

| Supplier | On-Time Delivery | Average Delay | Outstanding Qty |
|---|---:|---:|---:|
| Shea Group | 36.17% | 70.10 H | 7,200 |
| Williamson and Sons | 26.00% | 39.46 H | 6,400 |
| Armstrong-Andrews | 19.23% | 55.62 H | 5,550 |
| Callahan and Sons | 25.86% | 49.37 H | 5,450 |

Armstrong-Andrews deserves particular attention because of its low on-time delivery rate, substantial outstanding quantity, and extended average delivery delay.

Shea Group also represents a significant operational exposure due to its high procurement spending ($47.30M), largest outstanding quantity (7,200 units), average delay of 70.10 hours, and a shipping cost variance of $2,458.40.

</details>

<details>
<summary><b>4.5. Procurement Trend Analysis</b></summary>
<br>

Monthly purchase order values fluctuate significantly throughout the reporting period.

Monitoring these fluctuations can support:
- Procurement planning
- Budget allocation
- Supplier capacity planning
- Inventory replenishment
- Warehouse resource planning

Further analysis is required to determine whether these fluctuations are driven by seasonality, demand changes, or procurement decisions.

</details>

## 5. Business Recommendations

- Establish supplier performance scorecards.
- Prioritize suppliers with low delivery reliability.
- Investigate the root causes of outstanding orders.
- Establish supplier-specific delivery targets.
- Monitor shipping cost variances.
- Evaluate alternative suppliers to reduce dependency.
- Develop automated alerts for delayed purchase orders.
- Implement predictive analytics for supplier risk assessment.

## 6. Business Value

This dashboard supports data-driven decision-making across procurement and supply chain operations by enabling:

- Early identification of supplier risks
- Improved inventory availability
- Stronger supplier accountability
- Procurement cost optimization
- Improved delivery reliability
- More effective supplier negotiations

## 7. Technologies

- Microsoft Power BI
- PostgreSQL
- SQL
- DAX
- Power Query
- Data Modeling
- Business Intelligence
- Supply Chain Analytics

---

Part of the RetailSmart End-to-End Retail Analytics and Data Warehouse Project.
