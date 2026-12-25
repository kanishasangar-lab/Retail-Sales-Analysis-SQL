# Retail Sales Analysis Using SQL

A SQL-based retail analytics project using **MySQL** to explore sales
performance, customer purchasing patterns, product categories, monthly
revenue, and transaction timing.

## Project Overview

This project analyzes retail transaction data using MySQL. The workflow
covers database and table preparation, data cleaning, and ten
business-focused SQL questions. The analysis uses filtering,
aggregation, date and time functions, conditional logic, and a window
function to summarize the available data.

-   **Domain:** Retail / Sales Analytics
-   **Database:** MySQL
-   **Database name:** `retail`
-   **Final table:** `retail_sales`
-   **Dataset:** `SQL - Retail Sales Analysis.csv`
-   **Records after cleaning:** 1,997
-   **Business questions:** 10

## Objectives

-   Prepare the imported retail dataset for analysis.
-   Check data completeness and correct imported column names.
-   Convert date and time fields into appropriate SQL data types.
-   Standardize selected categorical values and refine numeric data
    types.
-   Analyze revenue by product category and month.
-   Explore customer age, category participation, and spending.
-   Compare transaction volumes across customer groups and time-of-day
    shifts.

## Tools and Technologies

  -----------------------------------------------------------------------
  Tool / Technology                   Purpose
  ----------------------------------- -----------------------------------
  MySQL                               Database creation, table
                                      preparation, data cleaning, and SQL
                                      analysis

  MySQL Workbench                     Writing and executing SQL queries
                                      and reviewing result grids

  CSV                                 Source data format
  -----------------------------------------------------------------------

## Dataset Description

The dataset contains retail transaction-level records with 11 fields.

  Column              Description
  ------------------- ----------------------------------------
  `transactions_id`   Unique identifier for each transaction
  `sale_date`         Date of the transaction
  `sale_time`         Time of the transaction
  `customer_id`       Customer identifier
  `gender`            Gender value recorded for the customer
  `age`               Customer age
  `category`          Product category purchased
  `quantity`          Number of units purchased
  `price_per_unit`    Price of one product unit
  `cogs`              Cost of goods sold
  `total_sale`        Total sales amount for the transaction

The cleaned table contains **1,997 records**, as confirmed in the
project report. The report does not specify the currency or provide the
original CSV file.

## Database and Table Setup

The database was created as `retail`. The imported table was renamed
from `sql - retail sales analysis` to `retail_sales`.

``` sql
CREATE DATABASE retail;
USE retail;

RENAME TABLE `sql - retail sales analysis`
TO retail_sales;
```

The final table contains the 11 fields listed in the dataset
description.

## Data Cleaning and Preparation

The following preparation steps are documented in the project:

1.  Renamed the imported table to `retail_sales`.
2.  Corrected the imported column names:
    -   `ï»¿transactions_id` to `transactions_id`
    -   `quantiy` to `quantity`
3.  Checked the listed fields for `NULL` values. The supplied validation
    result showed **0 matching records** at the time of checking.
4.  Included a deletion step for rows containing `NULL` values in the
    checked fields. The final cleaned dataset was confirmed to contain
    1,997 records; the report does not state a separate deleted-row
    count.
5.  Converted `sale_date` from text to the `DATE` data type using
    `STR_TO_DATE()` with the `%d-%m-%Y` format.
6.  Converted `sale_time` from text to the `TIME` data type using
    `STR_TO_DATE()` with the `%H:%i:%s` format.
7.  Refined column data types:
    -   `gender` to `VARCHAR(10)`
    -   `category` to `VARCHAR(50)`
    -   `price_per_unit`, `cogs`, and `total_sale` to `DECIMAL(10,2)`
8.  Standardized gender values from `M` and `F` to `Male` and `Female`.

## SQL Concepts Used

  -----------------------------------------------------------------------
  SQL concept                         Application in the project
  ----------------------------------- -----------------------------------
  DDL: `CREATE DATABASE`,             Created the database and modified
  `ALTER TABLE`, `RENAME TABLE`       table and column definitions

  DML: `UPDATE`, `DELETE`             Standardized gender values and
                                      included NULL-row cleanup

  `SELECT`, `WHERE`                   Retrieved and filtered transaction
                                      records

  `GROUP BY`, `ORDER BY`              Grouped and sorted analytical
                                      results

  Aggregate functions: `SUM()`,       Calculated revenue, transaction
  `COUNT()`, `AVG()`                  counts, and average age

  `DISTINCT`                          Counted unique customers within
                                      each category

  Date functions: `YEAR()`,           Analyzed monthly revenue by year
  `MONTH()`, `MONTHNAME()`            

  Time function: `HOUR()`             Classified transactions by time of
                                      day

  `STR_TO_DATE()`                     Converted text date and time values
                                      into native SQL types

  `CASE WHEN`                         Assigned transactions to Morning,
                                      Afternoon, and Evening shifts

  Subquery                            Filtered the monthly revenue
                                      ranking result

  Window function: `RANK() OVER()`    Ranked monthly revenue within each
                                      year
  -----------------------------------------------------------------------

**Scope note:** JOINs and CTEs are not shown in the SQL supplied for
this project and are therefore not listed as techniques used.

## Business Questions and SQL Analysis

The project addresses the following ten questions:

1.  **Which transactions occurred on 5 November 2022?**\
    Retrieved all transaction records for the specified date.

2.  **Which Clothing transactions in November 2022 had a quantity
    greater than 2?**\
    Filtered Clothing purchases within the month and selected
    transactions with more than two units.

3.  **What is the revenue generated by each product category?**\
    Summed `total_sale` by category and sorted the results from highest
    to lowest revenue.

4.  **What is the average age of customers purchasing Beauty
    products?**\
    Calculated the average customer age for Beauty transactions.

5.  **Which transactions had a total sale greater than 1,000?**\
    Retrieved high-value transaction records using a `total_sale`
    filter. The report includes the SQL query but does not provide a
    result screenshot or result values for this question.

6.  **How many transactions were recorded for each gender and
    product-category combination?**\
    Counted transaction IDs grouped by category and gender. These are
    transaction counts, not unique customer counts.

7.  **Which month had the highest revenue in each year?**\
    Aggregated monthly revenue and used
    `RANK() OVER(PARTITION BY year ORDER BY revenue DESC)` to identify
    the top-ranked month in each year.

8.  **Who are the top five customers by total spending?**\
    Summed transaction sales by customer and returned the five highest
    totals.

9.  **How many unique customers purchased from each product category?**\
    Counted distinct customer IDs within each category.

10. **How are transactions distributed across Morning, Afternoon, and
    Evening shifts?**\
    Used `HOUR()` and `CASE WHEN` to classify transactions, then counted
    transactions in each shift:

    -   Morning: before 12:00
    -   Afternoon: 12:00 to before 17:00
    -   Evening: 17:00 onward

## Key Findings

The following values are taken from the result screenshots and
interpretations included in the project report.

  -----------------------------------------------------------------------
  Analysis                            Observed result
  ----------------------------------- -----------------------------------
  Revenue by category                 Electronics: **313,810**; Clothing:
                                      **311,070**; Beauty: **286,840**

  Average age in Beauty transactions  **40.39 years**

  Highest displayed category/gender   Electronics--Female: **354**;
  transaction counts                  Clothing--Male: **353**

  Best-ranked month in 2022           December: **72,880**

  Best-ranked month in 2023           December: **69,145**

  Top customer by recorded spending   Customer 3: **38,440**

  Other top-spending customers        Customer 1: **30,750**; Customer 5:
                                      **30,405**; Customer 2: **25,295**;
                                      Customer 4: **23,580**

  Unique customers by category        Clothing: **149**; Electronics:
                                      **144**; Beauty: **141**

  Transactions by shift               Evening: **1,275**; Morning:
                                      **558**; Afternoon: **164**
  -----------------------------------------------------------------------

**Interpretation notes**

-   Electronics had the highest revenue in the displayed category
    result, with Clothing close behind.
-   December was the highest-ranked month in both years shown in the
    output.
-   Evening had the largest transaction count under the shift
    definitions used.
-   Clothing had the highest distinct-customer count among the three
    categories shown. Customers may appear in more than one category, so
    these category counts should not be added to calculate an overall
    unique-customer total.
-   Gender/category figures represent transactions, not distinct
    customers.
-   Revenue and spending values are shown in the dataset's numeric
    units. No currency symbol is assumed because the report does not
    specify a currency.
-   The December results describe the years shown in the output; they
    should not be generalized beyond the available data.

## Business Value

The analysis demonstrates how transaction data can support practical
retail questions:

-   **Category performance:** Revenue comparisons help identify the
    strongest categories in the displayed results.
-   **Customer understanding:** Age, gender/category transaction counts,
    and category-level distinct-customer counts provide a view of
    purchasing patterns.
-   **Customer value:** The top-spending query identifies customer IDs
    with the highest recorded sales totals.
-   **Sales timing:** Shift-level transaction counts show when
    transactions are most frequent in this dataset.
-   **Monthly performance:** Ranking monthly revenue within each year
    highlights the strongest month in the years shown.

These findings can help guide further investigation into category
performance, customer engagement, and staffing or promotional timing.
They are descriptive insights from this dataset, not proof of the causes
behind customer behaviour or sales patterns.

## Conclusion

This project demonstrates the use of MySQL to clean, prepare, and
analyze a retail transaction dataset containing **1,997 cleaned
records**. Ten business questions were addressed using SQL filtering,
grouping, aggregation, date/time functions, conditional logic, a
subquery, and the `RANK()` window function.

The supplied results show Electronics as the highest-revenue category,
December as the best-ranked month in each of the two years displayed,
and Evening as the shift with the most transactions. Overall, the
project demonstrates a practical SQL workflow for turning
transaction-level data into structured business insights.

## Future Scope

-   Add JOIN-based analysis if related customer, product, or store
    tables become available.
-   Use CTEs to structure longer analytical queries.
-   Build a monthly sales trend visualization or dashboard from the
    cleaned data.
-   Investigate profit or margin using `total_sale` and `cogs`, after
    confirming their business definitions and units.
-   Explore repeat purchasing and customer retention using customer IDs
    and transaction dates.
-   Validate the dataset's currency, date coverage, and business
    definitions before using the results for external business
    reporting.

## Project Reference

-   **Dataset:** `SQL - Retail Sales Analysis.csv`
-   **Dataset source:** A YouTube tutorial video; the exact video title,
    channel, and URL were not provided in the report.
-   **SQL reference:** [MySQL 8.0 Reference
    Manual](https://dev.mysql.com/doc/)

------------------------------------------------------------------------

*Project documentation by Kanisha Sangar.*

