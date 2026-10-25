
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

# Lotus Retail | Database Schema and Relationships

## 1. Overview

This stage of the Lotus Retail analytics project focused on implementing the cleaned dataset in MySQL Workbench, defining table structures, assigning primary and foreign keys, and establishing relationships between dimension and fact tables.

The database supports retail sales, customer, product, store, employee, date, and returns analysis across 2022–2024.

**Database name:** `lotus_retail`

## 2. Tools Used

- MySQL
- MySQL Workbench
- SQL

## 3. Database Structure

The database consists of dimension tables and fact tables organized to support analytical queries and reporting.

### Dimension Tables

| Table | Purpose |
|---|---|
| `dim_customers` | Stores customer information |
| `dim_date` | Stores calendar attributes, including year, quarter, month, week, day, weekend, and Ramadan indicators |
| `dim_employees` | Stores employee information and associated store assignments |
| `dim_products` | Stores product information, categories, prices, and cost-related attributes |
| `dim_stores` | Stores store information, including store name, governorate, region, and store type |

### Fact Tables

| Table | Purpose |
|---|---|
| `fact_orders_combined` | Contains combined order-level sales data for 2022, 2023, and 2024 |
| `fact_order_details` | Contains order-line details, including products, quantities, prices, discounts, revenue, and costs |
| `fact_returns` | Stores return and refund information, including return dates, reasons, amounts, refund methods, and statuses |

## 4. Primary Keys

Primary keys uniquely identify records within their respective tables.

| Table | Primary Key |
|---|---|
| `dim_customers` | `customer_id` |
| `dim_date` | `date_id` |
| `dim_employees` | `employee_id` |
| `dim_products` | `product_id` |
| `dim_stores` | `store_id` |
| `fact_orders_combined` | `order_id` |
| `fact_order_details` | `detail_id` |
| `fact_returns` | `return_id` |

Primary keys were defined to support record identification and relational integrity. The keys on `fact_order_details` and `fact_returns` should be confirmed against the final table definitions.

## 5. Foreign Keys and Relationships

Foreign keys connect related tables and help maintain referential integrity.

| Constraint | Child Table and Column | Referenced Table and Column |
|---|---|---|
| `fk_employees_store` | `dim_employees.store_id` | `dim_stores.store_id` |
| `fk_orders_customer` | `fact_orders_combined.customer_id` | `dim_customers.customer_id` |
| `fk_orders_date` | `fact_orders_combined.date_id` | `dim_date.date_id` |
| `fk_orders_employee` | `fact_orders_combined.employee_id` | `dim_employees.employee_id` |
| `fk_orders_store` | `fact_orders_combined.store_id` | `dim_stores.store_id` |
| `fk_order_details_order` | `fact_order_details.order_id` | `fact_orders_combined.order_id` |
| `fk_order_details_product` | `fact_order_details.product_id` | `dim_products.product_id` |
| `fk_returns_order` | `fact_returns.order_id` | `fact_orders_combined.order_id` |

The `fact_returns.order_id` relationship allows return records to be associated with their original orders. Multiple return records may reference the same order if the underlying data permits it.

**Note:** The constraint names shown above are documentation labels. Confirm the actual constraint names in MySQL Workbench before treating the list as a verified inventory.

## 6. Schema Implementation

The schema implementation involved:

- Reviewing table and column definitions.
- Correcting column names containing unexpected characters, including BOM-related prefixes such as `ï»¿`.
- Converting columns to appropriate data types where required.
- Checking identifier columns for duplicate values before assigning primary keys.
- Defining primary keys for record identification.
- Adding foreign keys to connect related tables.
- Reviewing relationships between orders, customers, dates, employees, stores, products, and returns.

### Returns Table

The `fact_returns` table contains the following fields:

| Column | Intended Data Type | Purpose |
|---|---|---|
| `return_id` | `VARCHAR(20)` | Unique return identifier and primary key |
| `order_id` | `VARCHAR(30)` | Associated order identifier and foreign key |
| `return_date` | `DATE` | Date the return was recorded |
| `return_reason` | `VARCHAR(100)` | Reason for the return |
| `return_amount` | `DECIMAL(12,2)` | Amount refunded to the customer |
| `refund_method` | `VARCHAR(30)` | Method used to issue the refund |
| `return_status` | `VARCHAR(30)` | Status of the return |

The data types in this table represent the intended analytical schema. They should be compared with the actual MySQL definitions, and conversions should be performed only after validating the source data formats.

## 7. Relationship Validation

Relationship validation is important to ensure that records connect correctly across the database.

Validation checks should include:

- Confirming primary key values are unique and non-null.
- Checking for duplicate return identifiers in `fact_returns`.
- Checking for missing order identifiers in return records.
- Identifying return records whose `order_id` does not exist in `fact_orders_combined`.
- Identifying unmatched customer, date, employee, store, and product references.
- Confirming that foreign key constraints exist in the database after implementation.

Some orders may have a `NULL` employee assignment because employee information was missing in the source data. These cases should be documented rather than assigned an employee without evidence.

## 8. Data Model

The schema follows a dimensional modeling approach, with descriptive dimension tables connected to transactional fact tables.

The main relationships support analysis of:

- Sales by date, customer, store, and employee.
- Product performance using order-line details.
- Revenue, costs, and calculated profit.
- Returns and refund amounts linked to original orders.
- Trends across 2022, 2023, and 2024.

The model supports SQL analysis and can serve as a foundation for Power BI reporting.

## 9. Scope and Limitations

The database schema provides a structured foundation for retail analysis, but several considerations remain:

- Successful data type conversion does not guarantee semantic accuracy.
- Matching aggregate totals does not prove that every individual record is correct.
- Foreign key validation depends on compatible column types and valid matching identifiers.
- Missing employee assignments may limit employee-level analysis.
- Return-date conversion requires confirmation of the original date format to avoid day/month ambiguity.
- Joining order-level totals directly to multiple order-detail rows can duplicate revenue and cost values. Aggregations should use the appropriate level of detail.
- Calculated profit based on revenue minus cost should be interpreted according to the business definition of the cost field.

## 10. Outcome

The Lotus Retail dataset was organized into dimension and fact tables in MySQL Workbench, with primary keys and foreign key relationships intended to support data integrity and analytical querying.

This stage establishes the database foundation for the next phase of the project: SQL-based business analysis, KPI development, and Power BI dashboard creation.


[View SQL Schema Documentation](lotus-retail-analytics/02_sql_schema/README.md)
# Lotus Retail | Database Schema and Relationships

## 1. Overview

This stage of the Lotus Retail analytics project focused on implementing the cleaned dataset in MySQL Workbench, defining table structures, assigning primary and foreign keys, and establishing relationships between dimension and fact tables.

The database supports retail sales, customer, product, store, employee, date, and returns analysis across 2022–2024.

**Database name:** `lotus_retail`

## 2. Tools Used

- MySQL
- MySQL Workbench
- SQL

## 3. Database Structure

The database consists of dimension tables and fact tables organized to support analytical queries and reporting.

### Dimension Tables

| Table | Purpose |
|---|---|
| `dim_customers` | Stores customer information |
| `dim_date` | Stores calendar attributes, including year, quarter, month, week, day, weekend, and Ramadan indicators |
| `dim_employees` | Stores employee information and associated store assignments |
| `dim_products` | Stores product information, categories, prices, and cost-related attributes |
| `dim_stores` | Stores store information, including store name, governorate, region, and store type |

### Fact Tables

| Table | Purpose |
|---|---|
| `fact_orders_combined` | Contains combined order-level sales data for 2022, 2023, and 2024 |
| `fact_order_details` | Contains order-line details, including products, quantities, prices, discounts, revenue, and costs |
| `fact_returns` | Stores return and refund information, including return dates, reasons, amounts, refund methods, and statuses |

## 4. Primary Keys

Primary keys uniquely identify records within their respective tables.

| Table | Primary Key |
|---|---|
| `dim_customers` | `customer_id` |
| `dim_date` | `date_id` |
| `dim_employees` | `employee_id` |
| `dim_products` | `product_id` |
| `dim_stores` | `store_id` |
| `fact_orders_combined` | `order_id` |
| `fact_order_details` | `detail_id` |
| `fact_returns` | `return_id` |

Primary keys were defined to support record identification and relational integrity. The keys on `fact_order_details` and `fact_returns` should be confirmed against the final table definitions.

## 5. Foreign Keys and Relationships

Foreign keys connect related tables and help maintain referential integrity.

| Constraint | Child Table and Column | Referenced Table and Column |
|---|---|---|
| `fk_employees_store` | `dim_employees.store_id` | `dim_stores.store_id` |
| `fk_orders_customer` | `fact_orders_combined.customer_id` | `dim_customers.customer_id` |
| `fk_orders_date` | `fact_orders_combined.date_id` | `dim_date.date_id` |
| `fk_orders_employee` | `fact_orders_combined.employee_id` | `dim_employees.employee_id` |
| `fk_orders_store` | `fact_orders_combined.store_id` | `dim_stores.store_id` |
| `fk_order_details_order` | `fact_order_details.order_id` | `fact_orders_combined.order_id` |
| `fk_order_details_product` | `fact_order_details.product_id` | `dim_products.product_id` |
| `fk_returns_order` | `fact_returns.order_id` | `fact_orders_combined.order_id` |

The `fact_returns.order_id` relationship allows return records to be associated with their original orders. Multiple return records may reference the same order if the underlying data permits it.

**Note:** The constraint names shown above are documentation labels. Confirm the actual constraint names in MySQL Workbench before treating the list as a verified inventory.

## 6. Schema Implementation

The schema implementation involved:

- Reviewing table and column definitions.
- Correcting column names containing unexpected characters, including BOM-related prefixes such as `ï»¿`.
- Converting columns to appropriate data types where required.
- Checking identifier columns for duplicate values before assigning primary keys.
- Defining primary keys for record identification.
- Adding foreign keys to connect related tables.
- Reviewing relationships between orders, customers, dates, employees, stores, products, and returns.

### Returns Table

The `fact_returns` table contains the following fields:

| Column | Intended Data Type | Purpose |
|---|---|---|
| `return_id` | `VARCHAR(20)` | Unique return identifier and primary key |
| `order_id` | `VARCHAR(30)` | Associated order identifier and foreign key |
| `return_date` | `DATE` | Date the return was recorded |
| `return_reason` | `VARCHAR(100)` | Reason for the return |
| `return_amount` | `DECIMAL(12,2)` | Amount refunded to the customer |
| `refund_method` | `VARCHAR(30)` | Method used to issue the refund |
| `return_status` | `VARCHAR(30)` | Status of the return |

The data types in this table represent the intended analytical schema. They should be compared with the actual MySQL definitions, and conversions should be performed only after validating the source data formats.

## 7. Relationship Validation

Relationship validation is important to ensure that records connect correctly across the database.

Validation checks should include:

- Confirming primary key values are unique and non-null.
- Checking for duplicate return identifiers in `fact_returns`.
- Checking for missing order identifiers in return records.
- Identifying return records whose `order_id` does not exist in `fact_orders_combined`.
- Identifying unmatched customer, date, employee, store, and product references.
- Confirming that foreign key constraints exist in the database after implementation.

Some orders may have a `NULL` employee assignment because employee information was missing in the source data. These cases should be documented rather than assigned an employee without evidence.

## 8. Data Model

The schema follows a dimensional modeling approach, with descriptive dimension tables connected to transactional fact tables.

The main relationships support analysis of:

- Sales by date, customer, store, and employee.
- Product performance using order-line details.
- Revenue, costs, and calculated profit.
- Returns and refund amounts linked to original orders.
- Trends across 2022, 2023, and 2024.

The model supports SQL analysis and can serve as a foundation for Power BI reporting.

## 9. Scope and Limitations

The database schema provides a structured foundation for retail analysis, but several considerations remain:

- Successful data type conversion does not guarantee semantic accuracy.
- Matching aggregate totals does not prove that every individual record is correct.
- Foreign key validation depends on compatible column types and valid matching identifiers.
- Missing employee assignments may limit employee-level analysis.
- Return-date conversion requires confirmation of the original date format to avoid day/month ambiguity.
- Joining order-level totals directly to multiple order-detail rows can duplicate revenue and cost values. Aggregations should use the appropriate level of detail.
- Calculated profit based on revenue minus cost should be interpreted according to the business definition of the cost field.

## 10. Outcome

The Lotus Retail dataset was organized into dimension and fact tables in MySQL Workbench, with primary keys and foreign key relationships intended to support data integrity and analytical querying.

This stage establishes the database foundation for the next phase of the project: SQL-based business analysis, KPI development, and Power BI dashboard creation.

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
