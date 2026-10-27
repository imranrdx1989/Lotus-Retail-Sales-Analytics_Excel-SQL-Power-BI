# Lotus Retail Analytics | Power BI Dashboard

## 1. Overview

This project uses Microsoft Power BI to transform the cleaned Lotus Retail dataset into an interactive business intelligence report. Building on the data preparation and SQL analysis stages, the dashboard is intended to help stakeholders explore sales performance, calculated profit, store performance, customer contributions, and returns across 2022–2024.

The report connects key performance indicators (KPIs) with visual analysis to support data-driven decision-making.

## 2. Business Objectives

The Power BI stage focuses on answering the following business questions:

- How did revenue, costs, and calculated profit change between 2022 and 2024?
- Which years contributed the most to revenue and calculated profit?
- Which stores generated the highest revenue, calculated profit, and order volume?
- Which products contributed most to revenue and calculated profit?
- Which customers generated the highest revenue and average order value?
- What are the most common return reasons?
- How do refund amounts vary by refund method?
- How can interactive reporting help identify performance patterns and areas for further investigation?

## 3. Tools and Technologies

- **Microsoft Power BI Desktop** - report development and data visualisation.
- **Power Query** - data import, transformation, and preparation where required.
- **DAX** - measures and calculations for KPIs and analytical reporting.
- **Data modelling** - relationships between fact and dimension tables.
- **SQL and MySQL** - upstream data storage, querying, and business analysis.

## 4. Data Sources

The dashboard is based on the Lotus Retail Analytics dataset prepared during the earlier project stages.

The database contains the following tables:

### Dimension Tables

- `dim_customers`
- `dim_date`
- `dim_employees`
- `dim_products`
- `dim_stores`

### Fact Tables

- `fact_orders_combined`
- `fact_order_details`
- `fact_returns`

These tables provide information about orders, order line items, customers, products, stores, employees, dates, and returns.

The final Power BI model should use appropriate relationships and consistent data types to support accurate filtering and aggregation.

## 5. Data Preparation and Modelling

The data preparation process includes:

- Reviewing data types and ensuring dates and monetary values are correctly interpreted.
- Standardising text fields and handling missing values where appropriate.
- Checking identifiers and duplicate records.
- Ensuring the combined order data covers 2022, 2023, and 2024.
- Establishing relationships between fact tables and their relevant dimensions.
- Validating key totals against the SQL analysis.
- Avoiding relationships or joins that duplicate order-level revenue and cost when analysing order-detail records.

### Data Modelling Considerations

A dimensional model can help separate descriptive attributes from transactional data.

- Use dimension tables to support filtering by customer, date, product, store, and employee.
- Use order-level facts for order counts and order-level revenue and cost.
- Use order-detail facts for product-level quantities, revenue, and cost.
- Use the returns fact table for return counts, reasons, refund methods, and recorded refund amounts.

The relationship design should be validated against the actual keys and data types. Return records should be connected to orders only after confirming the appropriate relationship and handling any unmatched identifiers.

## 6. Key Performance Indicators (KPIs)

The following verified SQL results provide reference values for checking equivalent Power BI measures.

| KPI | Value |
| --- | ---: |
| Total Orders | 12,000 |
| Total Revenue | EGP 45,351,907.00 |
| Total Cost | EGP 35,648,150.00 |
| Calculated Profit Before Returns | EGP 9,703,757.00 |
| Profit Margin Before Returns | 21.40% |
| Average Order Value | EGP 3,779.33 |
| Total Return Records | 1,056 |
| Total Recorded Refund Amount | EGP 4,013,190.00 |

**Metric definitions**

- **Total Orders:** Count of distinct order IDs.
- **Total Revenue:** Sum of order-level revenue.
- **Total Cost:** Sum of order-level cost.
- **Calculated Profit:** Total revenue minus total cost, before returns and refunds.
- **Profit Margin:** Calculated profit divided by total revenue, multiplied by 100.
- **Average Order Value (AOV):** Total revenue divided by the number of distinct orders.
- **Total Return Records:** Count of return records in the returns dataset.
- **Total Recorded Refund Amount:** Sum of the recorded refund amounts.

The DAX measures should use the appropriate fact table and aggregation level. In particular, order-level totals should not be summed repeatedly across order-detail rows.

## 7. Dashboard Analysis Areas

The following areas are recommended for the Power BI report. Include only the pages and visuals that are actually implemented in the final dashboard.

### 7.1 Executive Sales Overview

**Purpose:** Provide a high-level view of overall business performance.

Suggested visuals:

- KPI cards for total revenue, total orders, calculated profit, and profit margin.
- Annual revenue trend.
- Annual cost and calculated profit comparison.
- Year slicer for 2022–2024.

**Business value:** Helps stakeholders assess overall performance and identify changes that require further investigation.

### 7.2 Annual Performance Analysis

**Purpose:** Compare sales performance across the three years.

Verified SQL reference results:

| Year | Orders | Revenue (EGP) | Calculated Profit (EGP) | Profit Margin |
| --- | ---: | ---: | ---: | ---: |
| 2022 | 3,955 | 15,254,032.00 | 3,195,832.00 | 20.95% |
| 2023 | 3,987 | 14,516,634.00 | 3,188,454.00 | 21.96% |
| 2024 | 4,058 | 15,581,241.00 | 3,319,471.00 | 21.30% |

**Key observations:**

- Revenue declined in 2023 and recovered in 2024.
- Order volume increased each year.
- 2024 recorded the highest annual revenue and calculated profit.
- 2023 recorded the highest annual profit margin.

### 7.3 Store Performance Analysis

**Purpose:** Compare revenue, calculated profit, and order volume across retail stores.

Suggested visuals:

- Ranked bar chart of stores by revenue.
- Store comparison of revenue and calculated profit.
- Table containing store name, store type, revenue, calculated profit, and orders.
- Slicers for region, city, and store type, where supported by the data model.

**Key observation:** Lotus Cairo Festival City ranked first in revenue, calculated profit, and order volume in the SQL results. The three flagship stores occupied the top three revenue positions.

**Business value:** Helps identify stores that warrant closer performance review and supports comparisons across locations and store types.

### 7.4 Product Performance Analysis

**Purpose:** Evaluate product contribution to sales and calculated profit.

Suggested visuals:

- Top five products by revenue.
- Product-level comparison of revenue and calculated profit.
- Units sold by product.
- Product category and brand analysis, if those attributes are available in the report model.

**Key observation:** HP Laptop 15 ranked first by revenue among the five products in the supplied results, while Dell Inspiron 15 3000 generated the highest calculated profit among those five.

**Business value:** Helps distinguish high-revenue products from products with higher calculated profit and supports further investigation of product performance.

### 7.5 Customer Analysis

**Purpose:** Explore customer contributions to revenue and purchasing behaviour.

Suggested visuals:

- Top customers by total revenue.
- Customer order count and average order value.
- A table showing customer ID, revenue, order count, and average order value.

**Key observations from the supplied SQL results:**

- Customer `CUS00787` generated the highest revenue among the ten customers shown, at EGP 123,695.00.
- Customer `CUS02600` had the highest average order value in that group, at EGP 36,930.00.
- Customer `CUS00240` recorded the highest order count in the group, with 11 orders.

**Business value:** Helps distinguish high-revenue customers, frequent purchasers, and customers with high average order values.

### 7.6 Returns and Refund Analysis

**Purpose:** Understand return volumes, recorded refund amounts, and reasons for returns.

Suggested visuals:

- KPI cards for return records and total recorded refund amount.
- Return count by return reason.
- Refund amount by return reason.
- Return count and refund amount by refund method.

**Key observations:**

- The dataset contains 1,056 return records.
- Total recorded refunds amount to EGP 4,013,190.00.
- Duplicate Order was the most frequent return reason, with 197 records.
- Credit Card refunds had the highest total amount among the listed refund methods, at EGP 816,640.00.
- Fawry recorded the highest return count by refund method, at 186.

**Business value:** Supports investigation of order accuracy, product quality, fulfilment processes, and refund operations.

Return records and refund amounts should be analysed separately from sales KPIs unless a validated business rule has been implemented to reconcile returns with revenue and calculated profit.

## 8. Data Validation

Power BI results should be checked against the validated SQL outputs.

Recommended checks include:

- Confirm that total orders equal 12,000.
- Confirm that total revenue equals EGP 45,351,907.00.
- Confirm that total cost equals EGP 35,648,150.00.
- Confirm that calculated profit before returns equals EGP 9,703,757.00.
- Confirm that overall profit margin before returns equals 21.40%.
- Confirm that annual revenue, order counts, calculated profit, and margins match the SQL results.
- Confirm that return records total 1,056 and recorded refunds total EGP 4,013,190.00.
- Test slicers and cross-filtering for unexpected changes in totals.
- Check for duplicated facts caused by incorrect relationships or many-to-many joins.
- Verify that totals remain consistent when switching between report pages and filter selections.

Small differences may arise from different filter contexts, rounding, or calculation definitions. Investigate any discrepancies before publishing the dashboard.

## 9. Business Recommendations

Based on the SQL findings, the Power BI report can support the following areas of investigation:

1. Investigate the causes of the 2023 revenue decline and 2024 recovery.
2. Monitor calculated profit and profit margin alongside revenue.
3. Compare store performance by region, store type, order volume, and calculated profit.
4. Investigate product-level revenue and profitability rather than relying on revenue rankings alone.
5. Explore differences between high-revenue customers, frequent purchasers, and high-AOV customers.
6. Review duplicate-order and wrong-item returns to identify possible process improvements.
7. Investigate defective-product and quality-related returns.
8. Monitor refund volumes and amounts by refund method.

These are investigation priorities, not confirmed causal explanations. Further analysis is needed to establish why the observed patterns occur.

## 10. Limitations

- All monetary values are expressed in Egyptian Pounds (EGP).
- Calculated profit is revenue minus cost before returns and refunds.
- Calculated profit is not equivalent to net profit because operating expenses and other financial adjustments may not be included.
- Return records are not necessarily equivalent to unique returned orders.
- Recorded refund amounts have not been reconciled against sales revenue and calculated profit.
- Store and customer rankings describe observed results and do not establish the causes of performance differences.
- Dashboard accuracy depends on correct relationships, data types, aggregation levels, and measure definitions.
- Visuals and interactive features should only be described as implemented after they have been built and tested.

## 11. Conclusion

The Power BI stage builds on the Excel Power Query and MySQL analysis to provide a foundation for interactive reporting of Lotus Retail's performance across 2022–2024.

The verified SQL results provide reference measures for sales, costs, calculated profit, annual performance, stores, customers, and returns. Translating these results into a validated Power BI data model and clear visualisations can make the findings easier to explore and communicate.

The final report should prioritise consistent KPI definitions, accurate relationships, meaningful comparisons, and clear separation between recorded results and business interpretations.

## 12. Related Project Stages

- [Main Project Overview](../README.md)
- [Excel and Power Query Data Preparation](../01_excel_power_query/README.md)
- [MySQL Database Schema and Relationships](../02_sql_schema/README.md)
- [SQL Business Analysis](../03_sql_analysis/README.md)
