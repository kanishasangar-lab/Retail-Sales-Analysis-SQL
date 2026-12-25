create database retail;
USE retail;

SELECT *
FROM `sql - retail sales analysis`
LIMIT 1000;

# Renaming the table
RENAME TABLE `sql - retail sales analysis`
TO retail_sales;
select * from retail_sales;

# cleaning the Data

# renaming  `ï»¿transactions_id` TO `transactions_id`
ALTER TABLE retail_sales
RENAME COLUMN `ï»¿transactions_id` TO `transactions_id`;
ALTER TABLE retail_sales
RENAME COLUMN `quantiy` TO `quantity`;
show columns from retail_sales;

#Check records containing NULL values
SELECT COUNT(*)
FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR price_per_unit IS NULL
   OR quantity IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
SET SQL_SAFE_UPDATES = 0;

delete  from retail_sales where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or price_per_unit is null
or quantity is null
or cogs is null
or total_sale is null;
select * from retail_sales;

# changing datatype of date column
ALTER TABLE retail_sales
ADD COLUMN sale_date_new DATE;

UPDATE retail_sales
SET sale_date_new = STR_TO_DATE(sale_date, '%d-%m-%Y');
ALTER TABLE retail_sales
DROP COLUMN sale_date;

ALTER TABLE retail_sales
CHANGE COLUMN sale_date_new sale_date DATE;
show columns from retail_sales;
ALTER TABLE retail_sales
MODIFY COLUMN gender VARCHAR(10),
MODIFY COLUMN category VARCHAR(50),
MODIFY COLUMN price_per_unit DECIMAL(10,2),
MODIFY COLUMN cogs DECIMAL(10,2),
MODIFY COLUMN total_sale DECIMAL(10,2);
ALTER TABLE retail_sales
ADD COLUMN sale_time_new TIME;
UPDATE retail_sales
SET sale_time_new = STR_TO_DATE(sale_time, '%H:%i:%s');
ALTER TABLE retail_sales
DROP COLUMN sale_time;

ALTER TABLE retail_sales
CHANGE COLUMN sale_time_new sale_time time;

show columns from retail_sales;
# Replacing M with Male and F with Female
select distinct gender from retail_sales;

update retail_sales
set gender = 'Male'
where gender = 'M';

update retail_sales
set gender = 'Female'
where gender = 'F';

show columns from retail_sales;
-- ===============================================================================
-- 3. DATA ANALYSIS & BUSINESS QUESTIONS
-- ===============================================================================

-- Q1.Sales on a Specific Date: Retrieve transactions made on November 5, 2022.

Select * from retail_sales
where sale_date = '2022-11-05'

-- Q2.  Identify Clothing transactions with quantities greater than 2 during November 2022.

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND sale_date >= '2022-11-01'
  AND sale_date < '2022-12-01'
  AND quantity > 2;
  
  
  -- Q3. Calculate total sales revenue and transaction counts for each category.
select category,sum(total_sale) as revenue from retail_sales
group by category
order by revenue desc

-- Q4.Calculate the average age of customers purchasing Beauty products.
select * from retail_sales;
 select round(avg(age),2) as Age from retail_sales
 where category = 'Beauty';
 
 -- Q.5 identify transactions with sales exceeding 1,000.
 select * from retail_sales
 where total_sale > 1000;
 
 -- Q.6 Compare transaction counts by gender and product category.
select category,gender, count(transactions_id) as tot_trans from retail_sales
group by category,gender
order by count(transactions_id) desc

-- Q7.  Identify the best-selling month in each year based on total revenue.
SELECT *
FROM (
    SELECT
        YEAR(sale_date) AS year,
        MONTHNAME(sale_date) AS month,
        SUM(total_sale) AS revenue,
        RANK() OVER (
            PARTITION BY YEAR(sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS sales_rank
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date), MONTHNAME(sale_date)
) AS monthly_rank
WHERE sales_rank = 1
ORDER BY year;

-- Q.8 Identify customers with the highest total spending.
select customer_id,sum(total_sale) as total_sale from retail_sales
group by customer_id
order by total_sale desc
limit 5;

-- Q.9  Calculate the number of unique customers purchasing from each category.
select * from retail_sales;
select category,count(distinct(customer_id)) as individual from retail_sales
group by category
order by count(distinct(customer_id)) desc
 
 -- Q.10 Analyze transaction counts across Morning, Afternoon, and Evening shifts.
 SELECT
    CASE
        WHEN HOUR(sale_time) < 12 THEN 'Morning'
        WHEN HOUR(sale_time) < 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY shift
ORDER BY total_transactions DESC;









