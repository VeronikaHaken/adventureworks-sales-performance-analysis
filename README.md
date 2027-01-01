# AdventureWorks Sales Performance Analysis

An end-to-end data analytics portfolio project using SQL Server, Power Query and Power BI to explore sales performance, profitability, customer behaviour and regional trends.

The project demonstrates the complete analytical workflow, from data exploration and quality checks to data transformation, data modelling, DAX calculations and interactive reporting.

## Project Overview

The objective of this project is to analyse AdventureWorks sales data and identify key business patterns, performance drivers and potential areas for improvement.

The analysis focuses on:

- Sales performance and revenue trends
- Product and category profitability
- Territory and salesperson performance
- Online versus offline sales channels
- Customer purchasing behaviour and loyalty
- Customer recency and retention opportunities

## Tools & Technologies

- **SQL Server** – data exploration, quality checks and preparation
- **SQL (T-SQL)** – querying, joins, aggregations and analytical calculations
- **Power Query (M)** – data cleaning and transformation
- **Power BI** – data modelling, DAX measures and interactive visualisations
- **GitHub** – project versioning and documentation

## Dataset

The project uses the AdventureWorks2025 sample database.

The analysis covers sales orders from **May 30, 2022 to June 29, 2025**, including:

- 31,465 sales orders
- Customer and salesperson information
- Product, subcategory and category details
- Sales territories
- Sales order headers and order details

The dataset contains both online and offline sales transactions.

## Project Workflow

### 1. SQL Data Exploration

Explored the source database to understand its structure, relationships and business data.

Key activities:
- Analysed sales order volumes and date ranges
- Examined customer and product distributions
- Explored product categories and sales territories
- Calculated initial revenue and profitability metrics

### 2. Data Quality Checks

Performed data quality checks to assess the reliability and consistency of the source data.

Checks included:
- Missing and invalid values
- Duplicate records
- Referential integrity
- Invalid quantities and prices
- Reconciliation of sales order subtotals with order detail values
- Products without assigned subcategories
- Products that were never sold

### 3. Power Query & Data Transformation

Loaded 12 source tables from SQL Server into Power BI and performed the required transformations.

Key activities:
- Reviewed and adjusted data types
- Renamed selected columns for consistency
- Created a `FullName` column by combining customer and salesperson name fields
- Created a `SalesChannel` column based on the online order flag
- Created a dedicated Calendar table in Power BI

### 4. Data Modelling

Designed a relational data model to support consistent analysis across different business dimensions.

The model includes:
- Sales transaction data
- Product and customer dimensions
- Sales territory and salesperson dimensions
- Calendar dimension
- Dedicated DAX measures table

Relationships and filter directions were reviewed and tested to ensure correct filtering behaviour.

### 5. DAX & KPI Calculations

Created DAX measures to evaluate sales performance, profitability, customer behaviour and time-based trends.

Key KPIs include:

- Revenue
- Cost of Goods Sold (COGS)
- Gross Profit
- Gross Margin %
- Number of Orders
- Units Sold
- Average Order Value (AOV)
- Average Selling Price (ASP)
- Online and Offline Revenue Share
- Repeat Customer Revenue Share
- Customer Recency
- Year-over-Year Revenue Growth

The project uses DAX functions and techniques including `CALCULATE`, `FILTER`, `DISTINCTCOUNT`, `DIVIDE`, `REMOVEFILTERS`, `TREATAS` and `DATEDIFF`.

## Power BI Report

The report consists of seven interactive pages, providing different perspectives on sales performance and customer behaviour.

### 1. Product Performance

Analyses product and category performance, including revenue, units sold and profitability.

![Product Performance](Screenshots/product_performance.png)

### 2. Territory Performance

Compares sales and profitability across sales territories and geographical regions.

![Territory Performance](Screenshots/territory_performance.png)

### 3. Salesperson Performance

Evaluates salesperson contribution to revenue, orders and profitability.

![Salesperson Performance](Screenshots/salesperson_performance.png)

### 4. Sales Trends

Explores revenue development over time and identifies significant changes in sales performance.

![Sales Trends](Screenshots/sales_trends.png)

### 5. Online vs. Offline Performance

Compares online and offline sales channels in terms of revenue, order volume and average order value.

![Online vs Offline Performance](Screenshots/online_vs_offline.png)

### 6. Customer Performance

Analyses customer contribution, purchasing frequency, average customer value and customer loyalty.

![Customer Performance](Screenshots/customer_performance.png)

### 7. Customer Insights

Examines customer recency, purchasing patterns and the distribution of new and returning customers.

![Customer Insights](Screenshots/customer_insights.png)

## Key Business Insights

### 1. Customer Loyalty Drives Revenue

**Finding:**

Repeat customers represent **39.1% of active customers** but generate approximately **93.8% of total revenue**. One-time customers account for 60.9% of active customers while contributing approximately $6.77 million in revenue.

**Business Interpretation:**

Revenue is highly concentrated among returning customers. Although one-time customers represent the majority of the customer base, their contribution to total revenue is relatively small.

**Business Recommendation:**

Prioritise customer retention through targeted loyalty initiatives and personalised follow-up campaigns. Focus on converting one-time customers into repeat buyers, as even a relatively small improvement in repeat purchase behaviour could have a meaningful impact on revenue.

### 2. Higher Sales Volume Does Not Necessarily Mean Higher Profitability

**Finding:**

Store customers generate approximately **$80.49 million in revenue**, compared with $29.36 million from individual customers. However, store sales have a gross margin of **−2.88%**, while individual sales achieve **39.81%**.

**Business Interpretation:**

Despite generating substantially higher revenue, store customers are associated with negative gross profitability. This suggests that high sales volume alone does not guarantee a profitable customer segment.

**Business Recommendation:**

Conduct a deeper investigation into store-level pricing, product mix, discounts and costs. Identify the products and transactions contributing most to negative gross profit and evaluate opportunities to improve margins through pricing adjustments and more effective discount management.

### 3. Revenue Growth Accelerated in 2024

**Finding:**

Revenue increased by **38.18% in 2024** compared with 2023, with a particularly strong year-over-year increase of **43.90% in July 2024**.

The same period also shows a notable increase in new offline customers.

**Business Interpretation:**

The July 2024 increase represents a significant change in sales performance. The simultaneous growth in new offline customers suggests a possible relationship, although the available data does not establish its underlying cause.

**Business Recommendation:**

Investigate the factors behind the July 2024 growth, including customer acquisition, sales activities, product mix and changes in offline sales. If the underlying drivers can be identified, evaluate whether successful activities can be replicated in future periods.

### 4. Product Profitability Varies Significantly Across Categories

**Finding:**

Bikes contribute approximately **85% of total gross profit**, while Accessories achieve the highest category gross margin at **50.03%**.

At product level, 11 out of 12 Road-650 variants generate negative gross profit.

**Business Interpretation:**

Profitability differs considerably across product categories and individual products. While Bikes generate the largest absolute gross profit, Accessories achieve a significantly higher gross margin. The Road-650 product line also contains several loss-making variants.

**Business Recommendation:**

Review the profitability of individual products, particularly the Road-650 variants with negative gross profit. Evaluate pricing, costs and discount levels, while considering opportunities to strengthen the contribution of high-margin categories such as Accessories.

### 5. Territory Revenue Leaders Are Not Necessarily Profitability Leaders

**Finding:**

Australia achieves the highest gross margin at **32.23%**, while Southwest generates the highest revenue at approximately $24.18 million but a considerably lower margin of **6.47%**.

**Business Interpretation:**

The territories generating the highest revenue are not necessarily the most profitable. Regional differences in product mix, pricing and costs may influence profitability.

**Business Recommendation:**

Evaluate territory performance using both revenue and gross margin rather than revenue alone. Investigate the factors behind Australia's strong margin and assess whether similar practices could be applied in lower-margin territories. Prioritise further analysis of territories generating negative gross profit.

### 6. Online and Offline Sales Have Fundamentally Different Transaction Profiles

**Finding:**

Online sales account for **87.90% of orders** but only **26.73% of revenue**. Offline sales generate the remaining **73.27% of revenue** from just 12.10% of orders.

**Business Interpretation:**

The two sales channels have fundamentally different transaction profiles. Online sales generate a high volume of relatively low-value orders, whereas offline sales account for a much larger share of revenue despite having significantly fewer transactions.

**Business Recommendation:**

Develop channel-specific sales strategies. For online sales, investigate opportunities to increase average order value through product recommendations, cross-selling and product bundles. For offline sales, analyse the factors driving higher transaction values and evaluate opportunities to maintain and strengthen this channel's revenue contribution.

### 7. Customer Recency Reveals a Potential Retention Opportunity

**Finding:**

The **At Risk** segment, consisting of customers whose last purchase was between 91 and 180 days before the reference date of June 29, 2025, includes approximately **5,200 customers (27.4% of the customer base)** and generates approximately **$52 million in historical revenue**, representing roughly **47% of total revenue**. Despite being smaller than the Inactive segment, it contributes the highest historical revenue among all recency segments.

**Business Interpretation:**

Customers in the At Risk segment have previously contributed substantial revenue but have not made a recent purchase. Their historical contribution makes them a potentially valuable group for retention and reactivation activities.

**Business Recommendation:**

Prioritise the At Risk segment for targeted reactivation campaigns. Use previous purchasing behaviour and customer value to identify suitable offers and communication strategies. Monitor reactivation rates and subsequent revenue to evaluate campaign effectiveness.

## Repository Structure

```text
adventureworks-sales-performance-analysis/
│
├── README.md
│
├── SQL/
│   ├── 01_data_exploration.sql
│   ├── 02_data_quality_checks.sql
│   └── 03_data_preparation.sql
│
├── PowerBI/
│   ├── AdventureWorks_Sales_Performance_Analysis.pbix
│   └── README.md
│
├── Screenshots/
│   ├── product_performance.png
│   ├── territory_performance.png
│   ├── salesperson_performance.png
│   ├── sales_trends.png
│   ├── online_vs_offline.png
│   ├── customer_performance.png
│   └── customer_insights.png
│
└── Documentation/
    └── methodology.md
```


## Methodology & Limitations

Several methodological considerations should be taken into account when interpreting the results:

- **COGS calculation:** Cost of Goods Sold is calculated using the current `StandardCost` from the product table, rather than historical transaction-level costs. Therefore, gross profit and gross margin should be interpreted as analytical estimates, not historical accounting results.
- **Customer classification:** Where both `PersonID` and `StoreID` are populated, the customer is classified as a store customer.
- **Customer recency:** Recency segments use a fixed reference date of June 29, 2025, corresponding to the latest order date in the dataset.
- **Incomplete final month:** June 2025 contains data only through June 29.
- **Product data quality:** 209 products do not have an assigned subcategory, while 238 products have no corresponding sales order detail records.
- **Business interpretation:** Observed patterns and relationships do not establish causation. Further analysis would be required to confirm the underlying business drivers.

For a more detailed explanation of the analytical approach, calculation logic, assumptions and data limitations, see [Methodology & Limitations](Documentation/methodology.md).

## Project Files

The complete Power BI report is available in the `PowerBI` folder:

[AdventureWorks Sales Performance Analysis – Power BI Report](PowerBI/AdventureWorks_Sales_Performance_Analysis.pbix)

SQL scripts and supporting documentation are available in their respective folders.
