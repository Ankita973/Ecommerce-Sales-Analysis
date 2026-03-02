CREATE DATABASE indian_ecommerce;
USE indian_ecommerce;

RENAME TABLE `list of orders` TO orders;

RENAME TABLE `order details` TO order_details;

RENAME TABLE `sales target` TO sales_target;

select * from orders;
select * from order_details;
select * from sales_target;

DELETE FROM orders
WHERE `Order ID` IS NULL
   OR `Order Date` IS NULL;
   
DELETE FROM orders
WHERE CustomerName IS NULL;

SELECT *
FROM orders
WHERE `Order ID` IS NULL
   OR `Order ID` = ''
   OR `Order Date` IS NULL
   OR `Order Date` = '';
   
DELETE FROM orders
WHERE State IS NULL
   OR City IS NULL;
   
describe orders;

UPDATE orders
SET order_date_new = STR_TO_DATE(`Order Date`, '%d-%m-%Y');

SELECT *
FROM orders;

UPDATE orders
SET 
    CustomerName = TRIM(CustomerName),
    State = TRIM(State),
    City = TRIM(City);
    
 SELECT *
FROM orders
WHERE 
`Order ID` IS NULL
OR `Order Date` IS NULL
OR CustomerName IS NULL
OR State IS NULL
OR City IS NULL
OR order_date_new IS NULL;   

SELECT *,
COUNT(*) AS duplicate_count
FROM orders
GROUP BY 
`Order ID`,
`Order Date`,
CustomerName,
State,
City,
order_date_new
HAVING COUNT(*) > 1;

ALTER TABLE orders
ADD COLUMN order_year INT;

UPDATE orders
SET order_year = YEAR(order_date_new);

ALTER TABLE orders
ADD COLUMN order_month INT;

UPDATE orders
SET order_month = MONTH(order_date_new);

ALTER TABLE orders
ADD COLUMN order_month_name VARCHAR(20);

UPDATE orders
SET order_month_name = MONTHNAME(order_date_new);

 SELECT *
FROM order_details;

describe order_details;

UPDATE order_details
SET 
`Order ID` = TRIM(`Order ID`),
Category = TRIM(Category),
`Sub-Category` = TRIM(`Sub-Category`);

 SELECT *
FROM `sales_target`;

SELECT *,
COUNT(*) AS duplicate_count
FROM order_details
GROUP BY 
`Order ID`,
Amount,
Profit,
Quantity,
Category,
`Sub-Category`
HAVING COUNT(*) > 1;

SELECT *
FROM order_details
WHERE `Order ID`IS NULL
   OR Amount IS NULL
   OR Profit IS NULL
   OR Quantity IS NULL
   OR Category IS NULL
   OR `Sub-Category` IS NULL;
   
describe sales_target;

SELECT *
FROM sales_target
WHERE 
'Month of Order Date' IS NULL
OR 'Category' IS NULL
OR 'Target' IS NULL;

UPDATE sales_target
SET 
`Month of Order Date` = TRIM(`Month of Order Date`),
Category = TRIM(Category);

SELECT *,
COUNT(*) AS duplicate_count
FROM sales_target
GROUP BY 
`Month of Order Date`,
Category,
Target
HAVING COUNT(*) > 1;

ALTER TABLE sales_target
ADD COLUMN target_date DATE;

UPDATE sales_target
SET target_date = STR_TO_DATE(
    CONCAT('01-', `Month of Order Date`),
    '%d-%b-%y'
);

ALTER TABLE sales_target
ADD COLUMN target_year INT,
ADD COLUMN target_month INT;

UPDATE sales_target
SET 
target_year = YEAR(target_date),
target_month = MONTH(target_date);

DROP TABLE final_ecommerce;

CREATE TABLE final_ecommerce AS
SELECT 
    o.`Order ID`,
    o.order_date_new,
    o.order_year,
    o.order_month,
    o.order_month_name,
    o.CustomerName,
    o.State,
    o.City,
    
    d.Category,
    d.`Sub-Category`,
    d.Amount,
    d.Profit,
    d.Quantity
    
FROM orders o
JOIN order_details d 
    ON o.`Order ID` = d.`Order ID`;
    
SELECT * FROM final_ecommerce;

SELECT 
    order_year,
    order_month,
    Category,
    SUM(Amount) AS Actual_Sales
FROM final_ecommerce
GROUP BY order_year, order_month, Category;

SELECT 
    f.order_year,
    f.order_month,
    f.Category,
    f.Actual_Sales,
    s.Target,
    f.Actual_Sales - s.Target AS Gap
FROM (
    SELECT 
        order_year,
        order_month,
        Category,
        SUM(Amount) AS Actual_Sales
    FROM final_ecommerce
    GROUP BY order_year, order_month, Category
) f
JOIN sales_target s
    ON f.order_year = s.target_year
    AND f.order_month = s.target_month
    AND f.Category = s.Category;
    
SELECT COUNT(*) FROM final_ecommerce;

SELECT SUM(Amount) AS Total_Sales
FROM final_ecommerce;

SELECT SUM(Profit) AS Total_Profit
FROM final_ecommerce;

SELECT 
    SUM(Actual_Sales) AS Total_Actual,
    SUM(Target) AS Total_Target,
    SUM(Actual_Sales - Target) AS Total_Gap
FROM (
    SELECT 
        f.order_year,
        f.order_month,
        f.Category,
        SUM(f.Amount) AS Actual_Sales,
        s.Target
    FROM final_ecommerce f
    JOIN sales_target s
        ON f.order_year = s.target_year
        AND f.order_month = s.target_month
        AND f.Category = s.Category
    GROUP BY 
        f.order_year,
        f.order_month,
        f.Category,
        s.Target
) t;

SELECT 
    order_year,
    order_month,
    SUM(Amount) AS Monthly_Sales
FROM final_ecommerce
GROUP BY order_year, order_month
ORDER BY order_year, order_month;
SELECT 
    Category,
    SUM(Amount) AS Total_Sales
FROM final_ecommerce
GROUP BY Category
ORDER BY Total_Sales DESC
LIMIT 5;
select sum(amount) from final_commerce;