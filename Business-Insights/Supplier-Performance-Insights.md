# Supplier Performance & Risk Analytics

## Dashboard Overview

![Supplier Performance Dashboard](../power-bi/Supplier%20Performance%20%26%20risk%20Analytics2.jpg)

## Business Objective

Evaluate supplier performance, identify operational risks, improve delivery reliability, reduce procurement and transportation costs, and prevent inventory shortages across the RetailSmart supply chain.

## Key Performance Indicators

| KPI | Current Performance |
|---|---:|
| Total Suppliers | 200 |
| Total Purchase Order Value | $684.57M |
| On-Time Delivery Rate | 30.02% |
| Average Delay per Late Shipment | 50.77 hours |
| Order Fulfillment Rate | 98.43% |
| Outstanding Quantity | 177,000 units |
| Shipping Cost Variance | $383,823.24 |

---

## Business Problems, Insights & Recommended Actions

Click each business problem to explore the supporting evidence, business impact, and recommended actions.

<details>
<summary><b>Problem 1 — Poor On-Time Delivery Performance</b></summary>

### Dashboard Evidence

- Only 30.02% of eligible delivered shipments arrived on time.
- Approximately 69.98% arrived late.
- Late shipments experienced an average delay of 50.77 hours.

### Business Insight

Although suppliers fulfill most ordered quantities, delivery reliability remains a significant operational concern.

### Business Impact

- Potential inventory shortages
- Lost sales opportunities
- Increased safety stock requirements
- Disruption to replenishment schedules
- Reduced customer satisfaction

### Recommended Actions

- Conduct root cause analysis of delivery delays.
- Evaluate supplier, carrier, and warehouse performance.
- Establish delivery performance targets.
- Review supplier service-level agreements.
- Monitor delivery performance regularly.

</details>

<details>
<summary><b>Problem 2 — Outstanding Purchase Orders</b></summary>

### Dashboard Evidence

- Order fulfillment rate: 98.43%.
- Outstanding quantity: approximately 177,000 units.
- Armstrong-Andrews alone has 5,550 outstanding units.

### Business Insight

A high overall fulfillment rate can hide significant shortages at the supplier or product level.

### Business Impact

- Potential product stockouts
- Lost revenue opportunities
- Replenishment disruptions
- Increased emergency purchasing costs

### Recommended Actions

- Identify outstanding high-demand products.
- Connect purchasing, sales, and inventory data.
- Prioritize overdue open purchase orders.
- Investigate partially fulfilled and cancelled orders.
- Consider alternative sourcing when necessary.

</details>

<details>
<summary><b>Problem 3 — Supplier Dependency and Operational Risk</b></summary>

### Dashboard Evidence

Williamson and Sons appears among suppliers with high purchase value and high outstanding quantities.

Armstrong-Andrews demonstrates the following performance:

| KPI | Performance |
|---|---:|
| Purchase Order Value | $997,969.90 |
| Fulfillment Rate | 90.16% |
| On-Time Delivery Rate | 19.23% |
| Average Delay | 55.62 hours |
| Outstanding Quantity | 5,550 units |

### Business Insight

Suppliers with high purchasing importance and weak operational performance require additional investigation and risk management.

### Business Impact

- Supply chain disruption exposure
- Dependency on underperforming suppliers
- Potential inventory shortages
- Reduced operational flexibility

### Recommended Actions

- Calculate supplier share of total purchase value.
- Evaluate supplier reliability and capacity.
- Review supplier contracts and commitments.
- Identify qualified alternative suppliers.
- Consider dual sourcing for critical products.

</details>

<details>
<summary><b>Problem 4 — Excess Transportation Costs</b></summary>

### Dashboard Evidence

- Total shipping cost variance: $383,823.24.
- Armstrong-Andrews shipping cost variance: $1,915.19.

### Business Insight

If shipping cost variance is defined as actual cost minus planned cost, the positive variance indicates transportation spending above budget.

### Business Impact

- Increased logistics expenses
- Reduced operational efficiency
- Potential reduction in profit margins
- Budget planning challenges

### Recommended Actions

- Compare planned and actual shipping costs.
- Investigate the largest cost variances.
- Evaluate carrier and transportation route performance.
- Identify emergency shipping and additional freight charges.
- Improve transportation planning and cost controls.

</details>

<details>
<summary><b>Problem 5 — Lack of a Consolidated Supplier Risk Score</b></summary>

### Dashboard Evidence

The current dashboard evaluates supplier performance using individual metrics:

- Purchase order value
- On-time delivery rate
- Average delivery delay
- Order fulfillment rate
- Outstanding quantity
- Shipping cost variance

However, these metrics are not yet combined into a consolidated supplier risk score.

### Business Impact

- Difficulty prioritizing supplier improvement actions
- Inconsistent supplier evaluations
- Potential delays in identifying high-risk suppliers
- Limited proactive risk management

### Recommended Actions

Develop a Supplier Risk Score using normalized performance indicators and classify suppliers into three categories:

| Risk Level | Recommended Strategy |
|---|---|
| Low Risk | Maintain and monitor supplier relationships |
| Medium Risk | Investigate and implement improvement plans |
| High Risk | Prioritize corrective actions and evaluate alternatives |

Include shipment counts and supplier purchasing importance when evaluating risk.

</details>

---

## Proposed Performance Improvement Targets

| KPI | Current | Proposed Target |
|---|---:|---:|
| On-Time Delivery Rate | 30.02% | 60% |
| Average Delivery Delay | 50.77 hours | 24 hours |
| Order Fulfillment Rate | 98.43% | 99% |
| Outstanding Quantity | 177,000 | 100,000 |
| Shipping Cost Variance | $383,823 | $250,000 or less |

These preliminary targets require validation against operational capacity, supplier contracts, and business requirements.

---

## Analytics Implementation Roadmap

<details>
<summary><b>Phase 1 — Descriptive Analytics</b></summary>

Identify current supplier performance, purchasing trends, delivery delays, and outstanding orders.

Status: Dashboard developed; KPI and date relationship validation required.

</details>

<details>
<summary><b>Phase 2 — Diagnostic Analytics</b></summary>

Investigate the underlying causes of delivery delays, outstanding orders, and transportation cost variances.

</details>

<details>
<summary><b>Phase 3 — Predictive Analytics</b></summary>

Develop and evaluate machine learning models to predict future shipment delays and supplier operational risk.

</details>

<details>
<summary><b>Phase 4 — Prescriptive Analytics</b></summary>

Recommend supplier selection, sourcing strategies, inventory policies, and transportation improvements based on validated analytical findings.

</details>

---

## Conclusion

The primary operational concern identified within RetailSmart is delivery reliability rather than overall order fulfillment capability.

By combining supplier performance monitoring, root cause analysis, risk assessment, and predictive analytics, RetailSmart can support more informed procurement decisions, improve supply chain reliability, and reduce operational costs.

---

*This project uses simulated retail data for analytical demonstration purposes. Identified business impacts are potential risks, and recommended improvements have not yet been implemented or validated.*
