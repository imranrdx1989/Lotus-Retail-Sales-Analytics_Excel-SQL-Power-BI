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
