# Lotus Retail Analytics | End-to-End Data Analysis Project

## Project Overview

Lotus Retail Analytics is an end-to-end data analytics project focused on analyzing retail sales, profitability, customer behavior, product performance, store operations, and product returns across 2022, 2023, and 2024.

The project follows a complete analytics workflow, starting with data cleaning and validation in Excel Power Query, followed by database design and SQL analysis in MySQL, and concluding with interactive business reporting in Power BI.

The objective is to transform raw retail data into meaningful business insights that can support data-driven decision-making.

## Business Objectives

The project aims to answer key retail business questions:

- How did sales revenue and order volume change from 2022 to 2024?
- How much profit was generated, and what was the profit margin before returns?
- Which products, stores, and customer segments contribute most to business performance?
- What patterns can be identified in sales over time?
- How do returns and refunds affect retail performance?
- What opportunities exist to improve sales performance and operational efficiency?

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Excel Power Query | Data cleaning, transformation, and validation |
| MySQL | Database creation, table management, and relational schema design |
| SQL | Data exploration, KPI calculations, business analysis, and validation |
| Power BI | Interactive dashboards, data visualization, and reporting |
| GitHub | Project documentation, version control, and portfolio presentation |

## Project Workflow

The project is divided into four main stages.

### 1. Data Cleaning and Validation - Excel Power Query

The raw retail data was cleaned and prepared for analysis.

Key activities included:

- Standardizing text values and trimming unnecessary spaces.
- Reviewing missing values and duplicate customer records.
- Converting date columns into appropriate date formats.
- Converting numeric and currency-related fields into suitable data types.
- Appending order datasets for 2022-2023 and 2024 into a combined orders table.
- Checking data type conversion errors.
- Comparing source and cleaned revenue, cost, and return amount totals.

**Outcome:** A cleaned dataset prepared for database implementation and downstream analysis.

[View Excel Power Query Documentation](01_excel_power_query/README.md)

### 2. Database Design and Schema Implementation - MySQL

The cleaned dataset was organized into dimension and fact tables in the `lotus_retail` database.

**Dimension tables:**
- `dim_customers`
- `dim_date`
- `dim_employees`
- `dim_products`
- `dim_stores`

**Fact tables:**
- `fact_orders_combined`
- `fact_order_details`
- `fact_returns`

Key activities included:

- Defining table structures and appropriate column data types.
- Identifying primary keys and foreign key relationships.
- Establishing relationships between orders, customers, dates, employees, stores, products, and returns.
- Checking identifier uniqueness and referential integrity.
- Preparing a relational structure for analytical queries.

**Outcome:** A structured MySQL database designed to support retail reporting and analysis.

[View SQL Schema Documentation](C:\Users\dell\OneDrive - University of East Anglia\Data Analysis_Itonline\Reqruitment Support-ITOL\DA Project\Lotus Retail Sales Analytics_Excel, SQL & Power BI\lotus-retail-analytics\02_sql_schema/README.md)

### 3. Business Analysis - SQL

SQL was used to explore the retail data, calculate performance indicators, and investigate business trends.

The analysis focuses on:

- Annual sales revenue and order volume.
- Total costs and calculated profit.
- Average order value (AOV).
- Profit margin before returns.
- Product and store performance.
- Customer purchasing behavior.
- Return and refund patterns.

**Outcome:** Quantitative findings and business insights that provide a foundation for dashboard development and recommendations.

[View SQL Analysis Documentation](03_sql_analysis/README.md)

### 4. Interactive Reporting - Power BI

Power BI is the final reporting stage, intended to present the analysis through clear and interactive visualizations.

The reporting stage focuses on:

- Sales and order performance over time.
- Revenue, costs, calculated profit, and profit margin.
- Product and store comparisons.
- Customer and transaction trends.
- Returns and refund analysis.
- Interactive filtering to explore business performance across different dimensions.

**Outcome:** A business intelligence reporting layer that makes retail performance easier to explore and communicate.

[View Power BI Documentation](04_power_bi/README.md)

## Key Business Findings

The initial SQL analysis produced the following results for 2022-2024.

| KPI | Result |
|---|---:|
| Total Orders | 12,000 |
| Total Revenue | 45,351,907.00 |
| Total Cost | 35,648,150.00 |
| Calculated Profit Before Returns | 9,703,757.00 |
| Profit Margin Before Returns | 21.40% |
| Average Order Value | 3,779.33 |

*Note: The currency is not specified in the available dataset. Profit is calculated as revenue minus cost, and the profit margin is calculated as profit divided by revenue. These figures are before accounting for returns and refunds.*

### Annual Sales Performance

| Year | Orders | Revenue |
|---|---:|---:|
| 2022 | 3,955 | 15,254,032.00 |
| 2023 | 3,987 | 14,516,634.00 |
| 2024 | 4,058 | 15,581,241.00 |
| **Total** | **12,000** | **45,351,907.00** |

### Initial Observations

- **2024 recorded the highest annual revenue** among the three years analyzed.
- Order volume increased each year, from 3,955 orders in 2022 to 4,058 in 2024.
- Revenue declined in 2023 before increasing in 2024.
- The calculated profit margin before returns was 21.40% across the full period.

These results provide an initial overview of business performance. Further product, store, customer, and returns analysis is needed to explain the factors behind these trends.

## Data Quality and Limitations

Several validation steps were performed during data preparation and database implementation.

- Data type conversion errors were checked in Power Query.
- Source and cleaned totals for revenue, cost, and return amounts were compared.
- The combined orders dataset was checked for coverage across 2022, 2023, and 2024.
- Database identifiers and relationships were reviewed during schema implementation.

Some limitations should be considered when interpreting the results:

- Matching aggregate totals does not guarantee that every individual record is correct.
- Missing employee assignments may limit employee-level analysis.
- Revenue and cost totals must be aggregated at the correct level to avoid double-counting when joining order-level and order-detail tables.
- Returns and refunds should be incorporated carefully when calculating net sales and profitability.
- The currency and business definitions of the cost and profit measures should be confirmed before making financial comparisons.

## Business Value

This project demonstrates how retail data can be transformed into a structured analytical solution through data preparation, relational database design, SQL analysis, and business intelligence reporting.

The workflow supports:

- Monitoring sales and order performance.
- Evaluating calculated profitability.
- Comparing store and product performance.
- Investigating customer purchasing patterns.
- Understanding returns and refund activity.
- Supporting evidence-based business recommendations.

## Conclusion

The Lotus Retail Analytics project brings together Excel Power Query, MySQL, SQL, and Power BI in a single end-to-end workflow.

By preparing the data, structuring it into related tables, calculating business KPIs, and developing visual reporting, the project establishes a foundation for understanding retail performance across 2022-2024.

The next step is to build on the initial findings with deeper product, customer, store, and returns analysis, then present the strongest validated insights and actionable recommendations through the Power BI dashboard.

## Project Documentation

- [Excel Power Query - Data Cleaning and Validation](01_excel_power_query/README.md)
- [MySQL - Database Schema and Relationships](02_sql_schema/README.md)
- [SQL - Business Analysis and KPIs](03_sql_analysis/README.md)
- [Power BI - Dashboard and Insights](04_power_bi/README.md)
