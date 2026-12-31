-- Sales data analysis (SQLite). Table: sales (one row = one product line of an order)
-- Dates are stored as YYYY-MM-DD.

-- Q1. View the first 10 rows
SELECT * FROM sales ORDER BY row_id LIMIT 10;

-- Q2. Top 10 order lines by sales
SELECT order_id, customer_name, product_name, sales
FROM sales ORDER BY sales DESC LIMIT 10;

-- Q3. All orders from the West region in 2017
SELECT order_id, order_date, customer_name, state, sales
FROM sales
WHERE region = 'West' AND order_date BETWEEN '2017-01-01' AND '2017-12-31'
ORDER BY order_date, order_id;

-- Q4. List of all regions
SELECT DISTINCT region FROM sales ORDER BY region;

-- Q5. All category and sub-category combinations
SELECT DISTINCT category, sub_category FROM sales ORDER BY category, sub_category;

-- Q6. Customers whose name starts with 'A'
SELECT DISTINCT customer_name FROM sales
WHERE customer_name LIKE 'A%' ORDER BY customer_name;

-- Q7. Products with 'Chair' in the name
SELECT DISTINCT product_name FROM sales
WHERE product_name LIKE '%Chair%' ORDER BY product_name;

-- Q8. Order lines with sales between 500 and 1000
SELECT order_id, product_name, sales FROM sales
WHERE sales BETWEEN 500 AND 1000 ORDER BY sales DESC;

-- Q9. Orders placed in December 2017
SELECT order_id, order_date, customer_name, sales FROM sales
WHERE order_date BETWEEN '2017-12-01' AND '2017-12-31' ORDER BY order_date;

-- Q10. Orders from California, Texas or New York
SELECT order_id, state, city, sales FROM sales
WHERE state IN ('California', 'Texas', 'New York') ORDER BY state, sales DESC;

-- Q11. Technology and Furniture lines with sales above 2000
SELECT order_id, category, product_name, sales FROM sales
WHERE category IN ('Technology', 'Furniture') AND sales > 2000
ORDER BY sales DESC;

-- Q12. Top 10 loss-making order lines
SELECT order_id, product_name, sales, discount, profit FROM sales
WHERE profit < 0 ORDER BY profit ASC LIMIT 10;

-- Q13. Orders with a discount of 50% or more
SELECT order_id, product_name, discount, profit FROM sales
WHERE discount >= 0.5 ORDER BY discount DESC, profit ASC;

-- Q14. Same Day or First Class shipments in the Corporate segment
SELECT order_id, ship_mode, segment, order_date, ship_date FROM sales
WHERE ship_mode IN ('Same Day', 'First Class') AND segment = 'Corporate'
ORDER BY order_date DESC;

-- Q15. 5 most recent orders
SELECT DISTINCT order_id, order_date, customer_name FROM sales
ORDER BY order_date DESC, order_id DESC LIMIT 5;
