CREATE DATABASE practice;

USE practice;
CREATE TABLE Products(
    product_id INT PRIMARY KEY ,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

CREATE TABLE sales(
    sale_id INT PRIMARY KEY ,
    product_id INT ,
    quantity_sold INT,
    sale_date DATE,
    total_price FLOAT,
    FOREIGN KEY (product_id ) REFERENCES Products(product_id)
);

INSERT INTO Products(product_id,product_name,category,unit_price) VALUES
(101,"Laptop","Electronics",500.00),
(102,"Smartphone","Electronics",300.00),
(103,"Headphones","Electronics",30.00),
(104,"Keyboard","Electronics",20.00),
(105,"Mouse","Electronics",15.00);

INSERT INTO sales(sale_id,product_id,quantity_sold,sale_date,total_price)VALUES
(1,101,5,'2024-01-01',2500.00),
(2,102,3,'2024-01-02',900.00),
(3,103,2,'2024-01-02',60.00),
(4,104,4,'2024-01-03',80.00),
(5,105,6,'2024-01-03',80.00);


/*SQL Exercises : SQL Practice with Solution for Beginners and Experienced*/





/*SQL Practice Exercises for Beginners*/

/*1. Retrieve all columns from the Sales table.*/
SELECT * FROM sales;

/*2. Retrieve the product_name and unit_price from the Products table*/
SELECT product_name,unit_price FROM Products;

/*3. Retrieve the sale_id and sale_date from the Sales table.*/
SELECT sale_id,sale_date FROM sales;

/*4. Filter the Sales table to show only sales with a total_price greater than $100.*/
SELECT *
FROM sales
WHERE total_price>100;

/*5. Filter the Products table to show only products in the 'Electronics' category.*/
SELECT *
FROM Products
WHERE category='Electronics';

/*6. Retrieve the sale_id and total_price from the Sales table for sales made on January 3, 2024.*/
SELECT sale_id,total_price
FROM sales
WHERE sale_date='2024-01-03';

/*7. Retrieve the product_id and product_name from the Products table for products with a unit_price greater than $100.*/
SELECT product_id,Products.product_name
FROM Products
WHERE unit_price>100;

/*8. Calculate the total revenue generated from all sales in the Sales table.*/
SELECT SUM(total_price)AS total_revenue
FROM sales;

/*9. Calculate the average unit_price of products in the Products table*/
SELECT AVG(unit_price) AS average
FROM Products;

/*10. Calculate the total quantity_sold from the Sales table.*/
SELECT SUM(sales.quantity_sold) AS total_quantity_sold
FROM sales;

/*11. Count Sales Per Day from the Sales table*/

/*INSERT INTO sales(sale_id, product_id, sale_date, total_price) VALUES
(106,103,'2024-01-02',200.00);*/
/*DELETE FROM sales
WHERE sale_id=106;*/
SELECT sale_date,COUNT(*)AS Todays_sold
FROM sales
GROUP BY sale_date;

/*12. Retrieve product_name and unit_price from the Products table with the Highest Unit Price*/
SELECT product_name,unit_price
FROM Products
ORDER BY unit_price DESC
LIMIT 1;

/*13. Retrieve the sale_id, product_id, and total_price from the Sales table for sales with a quantity_sold greater than 4.*/
SELECT sale_id,product_id,total_price
FROM sales
WHERE quantity_sold>4;


/*14. Retrieve the product_name and unit_price from the Products table, ordering the results by unit_price in descending order.*/
SELECT product_name,unit_price
FROM Products
ORDER BY unit_price DESC;

/*15. Retrieve the total_price of all sales, rounding the values to two decimal places.*/
SELECT ROUND(SUM(total_price),2) AS total_sales
FROM sales;


/*16. Calculate the average total_price of sales in the Sales table.*/
SELECT AVG(total_price) FROM sales;

/*17. Retrieve the sale_id and sale_date from the Sales table, formatting the sale_date as 'DD-MM-YYYY'.*/
SELECT sale_id,DATE_FORMAT(sale_date,'%d-%m-%Y') AS date  FROM sales;


/*18. Calculate the total revenue generated from sales of products in the 'Electronics' category.*/
/*INSERT INTO sales(sale_id, product_id, quantity_sold, sale_date, total_price) VALUES
(6,102,5,'2024-01-2',300.00);

DELETE FROM sales
WHERE sale_id=6;*/
SELECT SUM(total_price) AS total_revenue
FROM sales
JOIN Products ON sales.product_id = Products.product_id
WHERE category='Electronics';


/*19. Retrieve the product_name and unit_price from the Products table, filtering the unit_price to show only values between $20 and $600.*/
SELECT product_name,unit_price
FROM Products
WHERE unit_price BETWEEN 20 AND 600;

/*20. Retrieve the product_name and category from the Products table, ordering the results by category in ascending order.*/
SELECT product_name,category
FROM Products
ORDER BY category ASC;


/*SQL Practice Exercises for Intermediate*/

/*1. Calculate the total quantity_sold of products in the 'Electronics' category.*/
SELECT SUM(quantity_sold) AS total_quantity_sold
FROM sales
JOIN Products ON sales.product_id = Products.product_id
WHERE category='Electronics';

/*2. Retrieve the product_name and total_price from the Sales table, calculating the total_price as quantity_sold multiplied by unit_price.*/
/*INSERT INTO sales(sale_id, product_id, quantity_sold, sale_date, total_price) VALUES
(6,101,3,'2024-01-04',1500.00);
DELETE FROM sales
WHERE sale_id=6;*/
SELECT product_name,ROUND(SUM(quantity_sold)*AVG(unit_price),2) AS total_price
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name;


/*3. Identify the Most Frequently Sold Product from Sales table*/
/*INSERT INTO sales(sale_id, product_id, quantity_sold, sale_date, total_price) VALUES
(6,101,3,'2024-01-04',1500.00);*/

SELECT MOST_frequent.product_name
FROM (SELECT product_name,COUNT(sale_id) AS frequency
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name
ORDER BY frequency DESC
LIMIT 1) AS MOST_frequent;


/*4. Find the Products Not Sold from Products table*/
INSERT INTO Products(product_id, product_name, category, unit_price) VALUES
(106,"Calculator","Educational",1200.00);

SELECT * FROM Products;

-- method-1(left exclusive Join)
SELECT product_name
FROM Products
LEFT JOIN sales ON Products.product_id = sales.product_id
WHERE quantity_sold IS NULL;

-- method-2
-- SELECT DISTINCT product_id FROM sales;
SELECT product_name
FROM Products
WHERE product_id NOT IN(SELECT DISTINCT product_id FROM sales);

/*5. Calculate the total revenue generated from sales for each product category.*/
SELECT category,SUM(total_price) AS total_revenue
FROM Products
LEFT JOIN sales ON sales.product_id = Products.product_id
GROUP BY Category;

/*6. Find the product category with the highest average unit price.*/
SELECT average.category
FROM(SELECT category,AVG(unit_price) AS average_unit_price
FROM Products
LEFT JOIN sales ON sales.product_id = Products.product_id
GROUP BY Category
ORDER BY average_unit_price DESC
LIMIT 1) AS average;


/*7. Identify products with total sales exceeding 100.*/
SELECT product_name,SUM(total_price) AS total_sales
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name
HAVING total_sales>100;


/*8. Count the number of sales made in each month.*/
SELECT DATE_FORMAT(sale_date,'%Y-%M') AS month,COUNT(sale_id) AS sales_count
FROM sales
GROUP BY month;


/*9. Retrieve Sales Details for Products with 'Smart' in Their Name*/
SELECT s.sale_id,s.sale_date,s.quantity_sold,s.total_price
FROM sales s
JOIN Products p ON s.product_id = p.product_id
WHERE product_name LIKE '%Smart%';\


/*10. Determine the average quantity sold for products with a unit price greater than $100.*/

 SELECT AVG(quantity_sold) AS Average_quantity_sold
 FROM sales s
 LEFT JOIN Products ON s.product_id = Products.product_id
 WHERE unit_price>100;

/*11. Retrieve the product name and total sales revenue for each product.*/
SELECT product_name,SUM(total_price) AS total_sales_revenue
FROM sales s
LEFT JOIN Products p ON s.product_id = p.product_id
GROUP BY product_name

/*12. List all sales along with the corresponding product names.*/

SELECT sale_id,product_name
FROM sales
LEFT JOIN Products ON sales.product_id = Products.product_id


/*13. Retrieve the top three product categories contributing to the highest percentage of total revenue generated from sales.*/
SELECT category,(SUM(total_price)/(SELECT SUM(total_price) FROM sales))*100 AS contribution
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY category
LIMIT 3;


/*14. Rank products based on total sales revenue.*/
SELECT product_name,SUM(total_price) as total_sales_revenue
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name
ORDER BY total_sales_revenue DESC ;


/*16. Categorize sales as "High", "Medium", or "Low" based on total price (e.g., > $200 is High, $100-$200 is Medium, < $100 is Low).*/

SELECT sale_id,
       CASE
           WHEN sales.total_price>200 THEN 'High'
           WHEN sales.total_price BETWEEN 100 AND 200 THEN 'Medium'
           ELSE 'LOW'
       END AS sales_category
FROM sales;

/*17. Identify sales where the quantity sold is greater than the average quantity sold.*/
SELECT *
FROM sales
WHERE quantity_sold>(SELECT AVG(quantity_sold) FROM sales);



/*SQL Practice Exercises for Advanced*/


/*1. List the Top 3 Products by Revenue Contribution Percentage*/
SELECT product_name,SUM(total_price) AS total_revenue,(SUM(total_price)/(SELECT SUM(sales.total_price) FROM sales)*100) AS contribution
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name
ORDER BY contribution DESC
LIMIT 3;


/*2. Write a query to create a view named Total_Sales that displays the total sales amount for each product along with their names and categories.*/
CREATE VIEW Total_Sales AS
SELECT product_name,category,SUM(total_price) AS revenue
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name , category;

SELECT * FROM Total_Sales;


/*3. Retrieve the product details (name, category, unit price) for products that have a quantity sold greater than the average quantity sold across all products.*/
-- method-1
SELECT product_name,category,unit_price,SUM(quantity_sold) AS total_quantity_sold
FROM sales
JOIN Products ON sales.product_id = Products.product_id
GROUP BY product_name,category,unit_price
HAVING total_quantity_sold>(SELECT AVG(quantity_sold) FROM sales);

-- method-2
SELECT Products.product_name,Products.category,Products.unit_price
FROM Products
WHERE product_id IN
(SELECT product_id
FROM sales
GROUP BY product_id
HAVING SUM(quantity_sold)>(SELECT AVG(quantity_sold) FROM sales));

/*4. Explain the significance of indexing in SQL databases and provide an example scenario where indexing could significantly improve query performance in the given schema.*/
CREATE INDEX idx_sale_date ON sales(sale_date);
SELECT *
FROM sales
WHERE sale_date='2024-01-03';

/*Update Table*/

/*rename Table name*/
ALTER TABLE demo
RENAME TO demo1;
ALTER TABLE demo1
RENAME TO demo;

CREATE TABLE demo(
    id INT PRIMARY KEY ,
    create_at DATE NOT NULL
);
SELECT * FROM demo;

/*1.drop column*/
ALTER TABLE demo
DROP COLUMN create_at;

/*ADD Column*/
ALTER TABLE demo
ADD COLUMN create_at DATE;

/*change column name*/
ALTER TABLE demo
CHANGE COLUMN create_at time DATE;

/*modify column*/
ALTER TABLE demo
MODIFY COLUMN time DATE NOT NULL ;

/*Update row value*/

INSERT INTO demo(id,time)  VALUES
(1,'2026-01-01'),
(2,'2026-02-01');

SELECT * FROM demo;

SET SQL_SAFE_UPDATES =0;
UPDATE demo
SET time='2026-02-05'
WHERE id=2;

SELECT * FROM Products;

/*CROSS product*/
SELECT * FROM sales
CROSS JOIN Products;

/*full join*/
SELECT *
FROM sales
LEFT JOIN Products ON sales.product_id = Products.product_id
UNION
SELECT *
FROM sales
RIGHT JOIN Products ON sales.product_id = Products.product_id;

/*left exclusive join*/

SELECT *
FROM sales
LEFT JOIN Products ON sales.product_id = Products.product_id
WHERE product_name IS NULL;

/*right exclusive join*/
SELECT *
FROM sales
RIGHT JOIN Products ON sales.product_id = Products.product_id
WHERE sale_id IS NULL;


