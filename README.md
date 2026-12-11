# 📉 E-commerce Customer Churn Analysis

Analyzed **50,000 customers** to identify which customer segments are most likely to churn and what the business can do to improve customer retention.

**Tools:** MySQL 8.0 (CTEs, Window Functions, Views) · Power BI · Excel

## 🎯 Business Questions

- What percentage of customers has churned?
- How do active and churned customers behave differently?
- Does a longer time since the last purchase relate to a higher churn rate?
- Which customer segments have the highest churn rates?
- What can the business do to retain active customers and win back churned ones?

## 📂 Dataset

- **Dataset:** [E-commerce Customer Behavior Dataset](https://www.kaggle.com/datasets/srisyra02/ecommerce-customer-behavior-dataset)
- **Records:** 50,000 customers
- **Columns:** 25
- **Target Variable:** `Churned` (0 = Active, 1 = Churned)

## 🛠️ Approach

**Data preparation in SQL:** Created a staging table, cleaned text values, handled missing and invalid values, converted data types, and validated data quality before analysis.

**Four areas of analysis:**

1. Overall customer churn rate
2. Behavior comparison between active and churned customers
3. Relationship between days since last purchase and churn
4. High-risk segmentation using purchase recency and login frequency (4 groups: 0–6, 7–11, 12–17, 18–46 logins)

## 📊 Key Findings

### Nearly 3 in 10 customers have churned

| Metric | Value |
|---|---:|
| Total customers | 50,000 |
| Active customers | 35,550 |
| Churned customers | 14,450 |
| **Churn rate** | **28.90%** |

### Churned customers show lower engagement

| Behavior (average) | Active | Churned |
|---|---:|---:|
| Cart abandonment rate | 54.15% | **64.15%** |
| Email open rate | **22.93%** | 15.89% |
| Login frequency | **12.64** | 9.12 |
| Total purchases | **13.85** | 11.36 |

### Purchase recency is associated with higher churn

Churn rates increased as the time since the last purchase increased.

### Highest-risk customer segment

Customers with **90+ days since their last purchase and 0–6 logins** had the highest churn rate.

- Total customers: 678
- Churned customers: 550
- Active customers: 128
- **Churn rate: 81.12%**

This rate is substantially higher than the overall churn rate of 28.90%.

## 📈 Power BI Dashboard

The dashboard consists of three pages:

1. **Customer Overview:** Overall churn metrics, customer distribution, and purchase recency.
2. **Customer Behavior Analysis:** Behavioral comparisons between active and churned customers.
3. **Customer Retention Strategy:** High-risk customer segments, key insights, and recommended business actions.

📄 [View Full Dashboard (PDF)](dashboard/Ecommerce_Customer_Churn_Dashboard.pdf)

## 💡 Business Recommendations

1. **Launch Win-back Campaigns:** Target the 550 churned customers in the high-risk segment with personalized messages and relevant offers to encourage repeat purchases.
2. **Strengthen Customer Engagement:** Proactively engage the 128 active customers in the same high-risk segment to reduce the risk of future churn.
3. **Monitor Retention Performance:** Track repeat purchase and customer reactivation rates to evaluate campaign effectiveness.

> **Note:** These findings describe relationships observed in the dataset and do not establish that any single behavior directly causes customer churn.
