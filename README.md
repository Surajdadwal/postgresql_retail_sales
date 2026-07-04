# Retail Sales Analysis SQL Project

## Project Overview

**Project Title**: Retail Sales Analysis  
**Level**: Beginner  
**Database**: `Challenge`

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries. This project is ideal for those who are starting their journey in data analysis and want to build a solid foundation in SQL.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup

- **Database Creation**: The project starts by creating a database named `challenge`.
- **Table Creation**: A table named `retail` is created to store the sales data. The table structure includes columns for transactions_id, sale_date, sale_time, customer_id, gender, age, category, quantity , price_per_unit, cogs (cost of goods sold), and total_sales.

```PostgreSQL
CREATE DATABASE challenge;

CREATE TABLE retail
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(20),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);
```

### 2. Data Exploration & Cleaning

- **Record Count**: Determine the total number of records in the dataset.
- **Customer Count**: Find out how many unique customers are in the dataset.
- **Category Count**: Identify all unique product categories in the dataset.
- **Null Value Check**: Check for any null values in the dataset and delete records with missing data.

```PostgreSQL
SELECT COUNT(*) FROM retail;
SELECT COUNT(DISTINCT customer_id) FROM retail;
SELECT DISTINCT category FROM retail;

SELECT * FROM retail
      WHERE transactions_id IS NULL
	  OR sale_date IS NULL
	  OR sale_time IS NULL
	  OR customer_id IS NULL
	  OR category IS NULL
	  OR quantity IS NULL
	  OR cogs IS NULL
	  OR total_sales IS NULL;

DELETE FROM reatil
	  WHERE transactions_id IS NULL
	  OR sale_date IS NULL
	  OR sale_time IS NULL
	  OR customer_id IS NULL
	  OR category IS NULL
	  OR quantity IS NULL
	  OR cogs IS NULL
	  OR total_sales IS NULL;
```

### 3. Data Analysis

The following SQL queries were developed to answer specific business questions:

1. **Retrieve all columns for sales made on '2022-11-05'?**
```PostgreSQL

	  SELECT * 
	  FROM retail
	  WHERE sale_date='2022-11-05';
```

2. **Retrieve all transactions where the category is 'Clothing' and the quantity sold more than 4 in the month of Nov 2022?**   
```PostgreSQL

      SELECT *
	  FROM retail
	  WHERE category='Clothing'
	  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30'
	  AND quantity>=4;
```	         

3. **Calculate the total sales and total orders for each category?**
```PostgreSQL

	  SELECT category,
	         SUM(total_sales) AS net_sales,
	         COUNT(*) AS total_orders
	  FROM retail
	  GROUP BY 1;
```

-- 4. **Find the average age of customers who purchased items from the 'Beauty' category?**
```PostgreSQL

	  SELECT ROUND(AVG(age),2) AS average_age
	  FROM retail
	  WHERE category='Beauty';
```

-- 5. **Find all transactions where the total_sales is greater than 1000?**
```PostgreSQL

	  SELECT * 
	  FROM retail
	  WHERE total_sales>1000;
```

-- 6. **Find the total number of transactions made by each gender in each category?**
```PostgreSQL

	  SELECT category,gender,
	         COUNT(*) AS total_transactions
	  FROM retail
	  GROUP BY 1,2
	  ORDER BY 1;
```

-- 7. **Calculate the average sale for each month. Find out best selling month in each year?**
```PostgreSQL

	  WITH avg_sal AS(
	  SELECT EXTRACT(YEAR FROM sale_date) AS Year,
	         EXTRACT(MONTH FROM sale_date) AS month,
	         ROUND(AVG(total_sales)::INT,2) AS average_sales
	  FROM retail
	  GROUP BY 1,2
	  ORDER BY 1, 3 DESC),
	  ranking AS(
	  SELECT year,month,average_sales,
	         RANK() OVER(PARTITION BY Year ORDER BY average_sales DESC) AS rnk
	  FROM avg_sal)
	  SELECT year,month,average_sales
	  FROM ranking
	  WHERE rnk=1;
```

-- 8. **Find the top 5 customers based on the highest total sales?**
```PostgreSQL

	  SELECT customer_id,
	         SUM(total_sales) AS Highest_sales
	  FROM retail
	  GROUP BY 1
	  ORDER BY 2 DESC
	  LIMIT 5;
```

-- 9. **Find the number of unique customers who purchased items for each category?**
```PostgreSQL

	  SELECT category,
	         COUNT(DISTINCT customer_id) AS unique_customers
	  FROM retail
	  GROUP BY 1;
```

-- 10. **Create each shift and number of orders(Example:- Morning <12, Afternoon between 12 To 17, Evening >17)?**
```PostgreSQL

	   WITH hourly_sales_data AS(
	           SELECT *,
	           CASE WHEN EXTRACT(HOUR FROM sale_time)<12 THEN 'Morning'
	           WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
			        ELSE 'Evening' 
			              END AS shift
	   FROM retail)
	   SELECT shift,COUNT(*) AS total_orders
	   FROM hourly_sales_data
	   GROUP BY 1
	   ORDER BY 2;
```


## Findings

- **Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
- **High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
- **Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
- **Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

- **Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
- **Trend Analysis**: Insights into sales trends across different months and shifts.
- **Customer Insights**: Reports on top customers and unique customer counts per category.

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.

## How to Use

1. **Clone the Repository**: Clone this project repository from GitHub.
2. **Set Up the Database**: Run the SQL scripts provided in the `database_setup.sql` file to create and populate the database.
3. **Run the Queries**: Use the SQL queries provided in the `analysis_queries.sql` file to perform your analysis.
4. **Explore and Modify**: Feel free to modify the queries to explore different aspects of the dataset or answer additional business questions.

## Author - Suraj Dadwal

This project is part of my portfolio, showcasing the SQL skills essential for data analyst roles.

### Stay Updated and Join the Community

