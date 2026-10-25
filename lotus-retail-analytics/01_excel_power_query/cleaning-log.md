Excel Power Query — Data Cleaning and Transformation
1. Project Overview

As part of the Lotus Retail Analytics project, Excel Power Query was used to clean, transform, and prepare retail datasets for further analysis in SQL and Power BI.

The objective was to improve data quality, standardise inconsistent values, handle missing data, combine split datasets, and prepare the tables for reliable reporting.

2. Tools Used
Microsoft Excel
Power Query Editor
Power Query M (generated transformation steps)
3. Tables Processed
Table	Description
dim_customers	Customer information and attributes
dim_products	Product information and pricing
fact_orders_2022_2023	Sales orders for 2022–2023
fact_orders_2024	Sales orders for 2024
fact_order_combined	Combined order records created by appending the two order tables
fact_order_details	Transaction-level sales data used as the source of truth for revenue calculations
fact_returns	Returns data prepared for return-related analysis
4. Data Cleaning and Transformation Steps
4.1 Remove Duplicates — dim_customers

Issue: The customer dataset contained approximately 50 duplicate rows.

Transformation: Used Power Query's Remove Duplicates functionality to remove duplicate records.

Purpose: Reduce redundant customer records and improve data consistency.

Validation: Check the uniqueness of customer_id and investigate any remaining duplicate customer identifiers. Removing identical rows across all columns does not automatically guarantee that customer_id is unique.

4.2 Handle Missing Values — dim_customers

Issue: Approximately 12% of values in the email column were missing.

Transformation: Inspected missing email values and considered the appropriate treatment.

Purpose: Identify incomplete customer contact information without introducing fabricated data.

Business rule: Missing email addresses should remain null unless a reliable source provides the correct value. Placeholder addresses should not be created as if they were genuine customer emails.

4.3 Handle Missing Values — fact_orders

Issue: Approximately 5% of values in employee_id were missing.

Transformation: Identified records with null employee IDs and investigated whether the values could be recovered from a reliable source.

Purpose: Assess the completeness of employee assignments before employee-level reporting.

Business rule: Unverified employee IDs are retained as null. Orders are not removed simply because their employee assignments are missing.

4.4 Change Data Types — dim_customers

Issue: The birth_date column was stored as text rather than a date.

Transformation: Changed birth_date to the appropriate Date data type.

Purpose: Enable date-based analysis and support age calculations where required.

Validation: Check for conversion errors and confirm that dates have been interpreted correctly.

4.5 Change Data Types and Clean Prices — dim_products

Issue: Product prices were stored as text in unit_price_text, including the EGP currency prefix.

Transformation: Removed the EGP prefix and converted the remaining values into a suitable numeric data type.

Purpose: Make product prices usable in calculations, comparisons, and reporting.

Validation: Check conversion errors and confirm that prices remain numeric. Apply the appropriate currency formatting separately when presenting the values.

4.6 Split Columns — dim_customers

Issue: The full_name column combined customer name components in a single field.

Transformation: Used Split Column by Delimiter with a space character.

Purpose: Separate name components when required for analysis.

Validation: Review names containing middle names, multiple spaces, or compound surnames. Retain the original full name if splitting creates ambiguous results.

4.7 Split Columns — dim_products

Issue: The product_name_raw column contained text requiring separation around a double-quote character (").

Transformation: Used Split Column by Delimiter with the double-quote character.

Purpose: Separate text components so that the product name can be inspected and cleaned according to the source format.

Validation: Inspect the resulting columns to ensure that the transformation preserves the intended product names and does not create unnecessary fragments.

4.8 Trim Text — dim_customers

Issue: The phone column contained leading or trailing spaces.

Transformation: Applied Trim to remove unnecessary spaces at the beginning and end of text values.

Purpose: Improve consistency and reduce problems when matching or comparing customer information.

Data handling: Phone numbers should remain text so that leading zeros and formatting are preserved.

4.9 Trim Text — fact_orders

Issue: The payment_method column contained leading or trailing spaces.

Transformation: Applied Trim to standardise the text values.

Purpose: Ensure that values such as Cash and Cash are treated consistently in grouping and reporting.

4.10 Standardise Text Case — dim_customers

Issue: The gender column contained inconsistent text capitalisation.

Transformation: Applied Capitalize Each Word to standardise the presentation of text values.

Purpose: Improve consistency in customer segmentation and reporting.

Validation: Inspect the distinct values after transformation to confirm that equivalent categories are represented consistently.

4.11 Append Queries — fact_orders

Issue: Sales orders for 2022–2023 and 2024 were provided in separate tables.

Transformation: Used Append Queries as New to combine fact_orders_2022_2023 and fact_orders_2024.

Output query: fact_order_combined

Purpose: Create a consolidated order dataset for analysis across the available years.

Validation:

Confirm that the columns align correctly by name.
Check the data types of corresponding columns.
Compare source row counts with the combined row count.
Investigate missing employee_id values after appending.

The source queries were retained as connection-only queries where appropriate, while the combined query was loaded into Excel as a table.

4.12 Merge Queries — fact_returns

Issue: Returns were supplied in a separate table from the sales data.

Transformation: Prepared the returns data for merging with the appropriate sales dataset using a verified matching key.

Purpose: Support analysis of returned items and return-related business questions.

Validation:

Confirm that the selected join keys represent the correct level of detail.
Check for unmatched records.
Check whether the merge duplicates sales rows.
Reconcile return amounts and sales totals after the transformation.

A merge should only be considered complete once the matching keys and resulting row counts have been validated. The returns table can also remain separate for modelling in Power BI if that better preserves the transaction structure.

5. Data Quality Considerations

The following issues require particular attention during validation:

Missing customer email addresses.
Missing employee assignments.
Duplicate customer records and customer key uniqueness.
Date and numeric conversion errors.
Inconsistent text values.
Unintended changes caused by splitting columns.
Row-count differences after appending.
Duplicate rows or incorrect totals following merges.

Missing values were not automatically treated as errors requiring replacement. Their treatment depends on the business meaning of each field and whether a reliable source exists.

6. Output of the Power Query Stage

The cleaned and transformed queries provide a prepared dataset for subsequent SQL validation, data modelling, and Power BI reporting.

The preparation stage establishes a repeatable process for handling source data and documenting known limitations before producing business insights.

7. Next Steps
Record actual row counts and missing-value counts before and after cleaning.
Validate customer and transaction keys.
Reconcile sales and return calculations using documented business rules.
Load the prepared datasets into SQL for reusable validation and business analysis.
Build a Power BI model with appropriate relationships and measures.
Produce a monthly sales report and evidence-based business recommendations.
8. Project Status

Completed: Power Query cleaning and transformation work, including the listed cleaning exercises and append preparation.

Validation still required: Final row-count reconciliation, key uniqueness checks, assessment of missing employee IDs, and confirmation that any returns merge preserves correct sales and return calculations.

Final validation results and business findings will be documented after the relevant checks have been completed.