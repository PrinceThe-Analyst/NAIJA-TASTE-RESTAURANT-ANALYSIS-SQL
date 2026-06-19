--- selecting the active database
USE naija_taste_data;
--- retrieving the  tables
SELECT*
FROM customer_data;

SELECT*
FROM product_data;

SELECT*
FROM sales_data;

--- joining sales and customer table
SELECT sales_data.sale_date, sales_data.total_price,
       customer_data.fullname, customer_data.location,
       product_data.product_name, product_data.price
FROM sales_data
LEFT JOIN customer_data
ON sales_data.customer_id = customer_data.customer_id
LEFT JOIN product_data
ON sales_data.product_id = product_data.product_id;

--- analysis of the said dataset
--- what is the top selling product?
SELECT product_name,
	   SUM(total_price) AS total_sales
FROM sales_data as SD
LEFT JOIN product_data as PD
ON sd.product_id = pd.product_id
GROUP BY pd.product_name
ORDER BY  total_sales DESC
LIMIT 5;

--- who is the highest purchasing customers?
SELECT fullname,
	   SUM(total_price) as total_sales
FROM sales_data as sd
LEFT JOIN customer_data as cd
ON sd.customer_id = cd.customer_id
GROUP BY cd.fullname 
ORDER BY total_sales DESC
LIMIT 5;

--- what location has the highest sales?
SELECT location,
	   SUM(total_price) as total_sales
FROM sales_data as sd
LEFT JOIN customer_data as cd
ON sd.customer_id = cd.customer_id
GROUP BY cd.location
ORDER BY total_sales DESC
LIMIT 5;

--- what is the year_on_year sales trend?
SELECT YEAR(sale_date) as fiscal_year,
	   SUM(total_price) as total_sales
FROM sales_data
GROUP BY fiscal_year
ORDER BY fiscal_year;

--- what is the average monthly trend?
SELECT 
	monthname(sale_date) as date_month,
    CAST(AVG(total_price) as DECIMAL(12,2)) AS avg_monthly_sales
FROM sales_data
GROUP BY date_month
ORDER BY FIELD(date_month, "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December");


