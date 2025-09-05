--  SQL RETAIL SALES ANALYSIS
CREATE DATABASE sql_project_p1;
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales(
transactions_id	INT,
sale_date	DATE,
sale_time	TIME,
customer_id	 INT,
gender	     VARCHAR(10),
age			INT,
category	VARCHAR(25),
quantity		INT,
price_per_unit	FLOAT,
cogs			FLOAT,
total_sale		FLOAT
);
SELECT * FROM retail_sales;
select count(*) from retail_sales;

-- DEAL WITH NULL VALUES
SELECT * FROM retail_sales 
WHERE 
	transactions_id IS NULL
	OR
    sale_date IS NULL
    OR
    sale_time IS NULL
    OR
    customer_id IS NULL
    OR 
    gender IS NULL
    OR 
    category IS NULL
    OR 
    quantity IS NULL
    OR
    price_per_unit IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL
    ;
    
-- DATA EXPLORATION

SELECT count(*) as total_sale FROM retail_sales;

-- HOW MANY unique CUSTOMERS WE HAVE

SELECT COUNT(DISTINCT(customer_id)) from retail_sales;

-- HOW MANY CATEGORIES WE HAVE

SELECT DISTINCT(category) from retail_sales;

-- DATA ANALYSIS AND BUSINESS PROBLEMS

-- Q.1. Retrieve all columns for sales made on '2022-11-05'

SELECT * FROM retail_sales where sale_date = '2022-11-05';

-- Q.2. Retrieve all transactions where the category is 'clothing' and 
-- the quantity sold is more than 10 in the month of Nov-2022

SELECT * from retail_sales 
WHERE
category = 'clothing'
AND 
quantity > 10
AND 
sale_date >= '2022-11-01'
AND
sale_date < '2022-12-01';

-- Q.3.Write a query to calculate the total sale for each category

SELECT category, SUM(total_sale) AS total_Sale_by_category, COUNT(*) AS total_orders_by_category
FROM retail_sales
GROUP BY category;

-- Q.4 Find Average age of customers who purchased items from the 'Beauty' category

SELECT category, ROUND(avg(age), 2) AS Average_Age from retail_sales 
WHERE
category = 'Beauty';

-- Q.5. Find all transactions where total sales > 1000

SELECT * from retail_sales 
WHERE
total_sale>1000;

-- Q.6. Find number of transactions made by each gender in each category

SELECT category, gender, COUNT(transactions_id) AS transactions from retail_sales
GROUP BY
 category, gender;
 
 -- Q.7. Calculate average sale for each month. Find out best selling month/
 
SELECT 
    MONTHNAME(sale_date) AS sale_month, 
    ROUND(AVG(total_sale), 2) AS avg_sale
FROM retail_sales
GROUP BY MONTHNAME(sale_date)
ORDER BY avg_sale DESC;

-- Q.8. Top 5 customers based on the highest total sales

SELECT 
	customer_id,
	SUM(total_sale) as TOTAL_SALE
FROM
	retail_sales
GROUP BY
	customer_id
ORDER BY
	TOTAL_SALE DESC
LIMIT
	3;
    
-- Q.9. Find number of unique customers who purchased from each category

SELECT 
	category,
	COUNT(DISTINCT customer_id) AS customers
FROM 
	retail_sales
GROUP BY
	category;
    
-- Q.10. Create shift and number of orders (ex: Morning < 12, 12< Afternoon < 17, Evening>17)

SELECT
	CASE
    WHEN sale_time < '12:00:00'
    Then "Morning"
    WHEN sale_time >= '12:00:00' AND sale_time < '17:00:00'
    THEN "Afternoon"
    ELSE "Evening"
    END AS "Shift",
COUNT(*) AS total_orders
FROM 
	retail_sales
GROUP BY Shift;
    
-- END OF PROJECT