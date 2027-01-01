# Project Methodology

This document describes the methodology, data preparation process, data model, KPI definitions and analytical considerations used in the AdventureWorks Sales Performance Analysis project.

## 1. Data Sources & Dataset

The analysis is based on the AdventureWorks2025 sample database, accessed through SQL Server.

The dataset covers sales transactions from May 30, 2022 to June 29, 2025, containing 31,465 sales orders.

The following source tables were used:

**Sales:**
- SalesOrderHeader
- SalesOrderDetail
- Customer
- SalesTerritory
- SalesPerson
- SpecialOffer
- SpecialOfferProduct
- Store

**Production:**
- Product
- ProductSubcategory
- ProductCategory

**Person:**
- Person

A separate Calendar table was created directly in Power BI to support time-based analysis.

## 2. SQL Data Exploration & Data Quality

SQL Server and T-SQL were used to explore the source database, understand the available data and perform data quality checks before loading the data into Power BI.

### Data Exploration

The initial exploration focused on:

- Sales order volumes and date ranges
- Sales order status distribution
- Revenue, Cost of Goods Sold and Gross Profit
- Customer structure and customer types
- Product categories and subcategories
- Number of distinct products sold
- Products with no recorded sales

### Data Quality Checks

The following checks were performed:

- Missing and invalid values in key columns
- Duplicate sales order detail identifiers
- Invalid order quantities and unit prices
- Invalid discount values
- Missing shipping dates and customer identifiers
- Missing territory identifiers
- Referential integrity between sales order details and product records
- Reconciliation of sales order subtotals with aggregated order detail values
- Products without assigned subcategories
- Products without corresponding sales order detail records
- Missing or non-positive product costs and list prices

### Key Data Quality Findings

- No invalid ProductID references were identified in SalesOrderDetail.
- 209 products do not have an assigned product subcategory.
- 238 products have no corresponding sales order detail records and therefore have no recorded sales in the analysed dataset.

The checks helped identify data characteristics that needed to be considered during the subsequent analysis.

## 3. Power Query & Data Transformation

Data was imported from SQL Server into Power BI using Import mode.

Power Query was used to prepare and standardise the source tables before building the data model.

Key transformations included:

- Reviewing and adjusting column data types
- Renaming selected columns for consistency and readability
- Creating a FullName column by combining FirstName, MiddleName and LastName
- Creating a SalesChannel column based on OnlineOrderFlag to distinguish online and offline transactions
- Reviewing transformed data for consistency

A dedicated Calendar table was created in Power BI to support time intelligence and date-based filtering.

## 4. Data Modelling

A relational data model was designed to support analysis across sales transactions, products, customers, territories and salespeople.

The model includes:

- Sales transaction tables
- Product-related dimension tables
- Customer and salesperson information
- Sales territory information
- Calendar dimension
- Dedicated measures table

Relationships were configured and tested to ensure that filters propagate correctly across the model.

The Calendar table provides the date dimension used for analysing sales trends and year-over-year performance.

## 5. KPI Definitions & DAX Calculations

DAX measures were created to evaluate sales performance, profitability, sales channels and customer behaviour.

### Sales Performance

- Revenue: Total sales revenue calculated from sales order detail LineTotal.
- Number of Orders: Distinct count of sales orders.
- Units Sold: Total quantity of products sold.
- Average Order Value (AOV): Revenue divided by the number of orders.
- Average Selling Price (ASP): Revenue divided by units sold.
- Average Units per Order: Units sold divided by the number of orders.

### Profitability

- COGS: Cost of Goods Sold calculated using order quantities and current product StandardCost.
- Gross Profit: Revenue minus COGS.
- Gross Margin %: Gross Profit divided by Revenue.
- Average Cost per Unit: Total COGS divided by units sold.
- Total Discount: Total discount value.
- Maximum Discount %: Maximum discount percentage applied.

### Sales Channel Analysis

Sales channels are classified using the OnlineOrderFlag:

- Online
- Offline

The analysis includes:

- Revenue by sales channel
- Order count by sales channel
- Revenue share by sales channel
- Order share by sales channel
- Average Order Value by sales channel
- Units sold by sales channel

### Customer Analysis

Customer measures were created to evaluate purchasing frequency, customer contribution and loyalty.

The analysis includes:

- Total customers
- Customers with orders
- One-time customers
- Repeat customers
- One-time customer rate
- Repeat customer revenue share
- Revenue per customer
- Average orders per customer
- New and returning customers over time
- Customer recency

### Time-Based Analysis

Time-based measures include:

- Revenue Previous Year
- Revenue YoY Growth %
- New and returning customers over time

These measures support the evaluation of sales development and changes in customer behaviour.

## 6. Customer Classification & Recency

### Customer Classification

Customers were classified into two groups:

- Store customers
- Individual customers

Where both PersonID and StoreID are populated, StoreID takes priority and the customer is classified as a store customer.

### Customer Loyalty

Customers were classified according to their purchasing frequency:

- One-Time Customers: Customers with one recorded sales order.
- Repeat Customers: Customers with more than one recorded sales order.

### Customer Recency

Customer recency was calculated using a fixed reference date of June 29, 2025, corresponding to the latest order date in the dataset.

Customers were assigned to the following segments based on the number of days since their last purchase:

| Segment | Days Since Last Purchase |
|---|---:|
| Active | 0–90 days |
| At Risk | 91–180 days |
| Inactive | 181–365 days |
| Dormant | More than 365 days |
| No Orders | No recorded orders |

The fixed reference date ensures that recency classifications remain consistent and reproducible within the analysed dataset.

## 7. Methodological Assumptions & Limitations

Several assumptions and limitations should be considered when interpreting the analytical results.

### Cost of Goods Sold

COGS is calculated using the current StandardCost from the Production.Product table rather than historical transaction-level costs.

Consequently, Gross Profit and Gross Margin represent analytical estimates based on current product costs, not historical accounting profitability.

### Customer Classification

Where both PersonID and StoreID are populated, StoreID takes priority and the customer is classified as a store customer.

### Customer Recency

Customer recency is based on a fixed reference date of June 29, 2025. The classifications therefore reflect customer activity relative to the dataset's latest available order date rather than the current date.

### Data Completeness

The dataset covers transactions only through June 29, 2025. Therefore, June 2025 represents an incomplete month and should be interpreted accordingly.

Some products do not have an assigned subcategory, while other products have no recorded sales in the analysed period.

### Business Interpretation

The analysis identifies patterns, relationships and potential business opportunities. However, the observed relationships do not establish causation.

Further investigation would be required to confirm the underlying drivers of the identified trends and differences in performance.

## 8. Analytical Scope

The final Power BI report provides seven analytical perspectives:

1. Product Performance
2. Territory Performance
3. Salesperson Performance
4. Sales Trends
5. Online vs. Offline Performance
6. Customer Performance
7. Customer Insights

Together, these report pages provide an overview of sales performance, profitability, customer behaviour and potential business improvement opportunities.
