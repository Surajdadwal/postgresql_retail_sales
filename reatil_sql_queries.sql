             -- Creating Table --

CREATE TABLE IF NOT EXISTS reatil(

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
	   total_sales FLOAT
); 

	   -- Data Cleaning--

--    we can find null values by checking single columns one by one.
      
	  SELECT * FROM retail
      WHERE transactions_id IS NULL;

	  SELECT * FROM retail
      WHERE sale_date IS NULL;

--    We can check columns together combined with OR operator.
      
	  SELECT * FROM retail
      WHERE transactions_id IS NULL
	  OR sale_date IS NULL
	  OR sale_time IS NULL
	  OR customer_id IS NULL
	  OR category IS NULL
	  OR quantity IS NULL
	  OR cogs IS NULL
	  OR total_sales IS NULL;

--    We have find 3 Null values in quantity,cogs and total_sales.Now we can delete those null datas.

	  DELETE FROM reatil
	  WHERE transactions_id IS NULL
	  OR sale_date IS NULL
	  OR sale_time IS NULL
	  OR customer_id IS NULL
	  OR category IS NULL
	  OR quantity IS NULL
	  OR cogs IS NULL
	  OR total_sales IS NULL;


             -- Data Exploration --

--    How many total sales we have in the retail table?

      SELECT COUNT(*) 
	  FROM retail;          -- 1997.



--    How many unique customers we have?

      SELECT COUNT(DISTINCT customer_id) AS unique_customers
	  FROM retail;          -- 155.




--         Data Analysis and Business related Top 10 question/answers.


-- 1. Retrieve all columns for sales made on '2022-11-05'?

	  SELECT * 
	  FROM retail
	  WHERE sale_date='2022-11-05';

-- 2. Retrieve all transactions where the category is 'Clothing' and the quantity sold more than 4 in the month of Nov 2022?   

      SELECT *
	  FROM retail
	  WHERE category='Clothing'
	  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30'
	  AND quantity>=4;
	         

-- 3. Calculate the total sales and total orders for each category?

	  SELECT category,
	         SUM(total_sales) AS net_sales,
	         COUNT(*) AS total_orders
	  FROM retail
	  GROUP BY 1;

-- 4. Find the average age of customers who purchased items from the 'Beauty' category?

	  SELECT ROUND(AVG(age),2) AS average_age
	  FROM retail
	  WHERE category='Beauty';

-- 5. Find all transactions where the total_sales is greater than 1000?

	  SELECT * 
	  FROM retail
	  WHERE total_sales>1000;

-- 6. Find the total number of transactions made by each gender in each category?

	  SELECT category,gender,
	         COUNT(*) AS total_transactions
	  FROM retail
	  GROUP BY 1,2
	  ORDER BY 1;

-- 7. Calculate the average sale for each month. Find out best selling month in each year?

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

-- 8. Find the top 5 customers based on the highest total sales?

	  SELECT customer_id,
	         SUM(total_sales) AS Highest_sales
	  FROM retail
	  GROUP BY 1
	  ORDER BY 2 DESC
	  LIMIT 5;

-- 9. Find the number of unique customers who purchased items for each category?

	  SELECT category,
	         COUNT(DISTINCT customer_id) AS unique_customers
	  FROM retail
	  GROUP BY 1;

-- 10. Create each shift and number of orders(Example:- Morning <12, Afternoon between 12 To 17, Evening >17)?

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

--Done.