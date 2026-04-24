create database retail_sales_db;
use retail_sales_db;
select * from brands;
Select * from categories;
Select * from customers;
Select * from order_items;
Select * from orders;
Select * from products;
Select * from staffs;
Select * from stocks;
Select * from stores;
-- task 3 Inner Join for Order Details
SELECT 
    o.order_id,
    
    p.product_name,
    oi.quantity,
    oi.list_price,
    oi.discount,
    oi.total_price
FROM orders o
JOIN order_items oi 
    ON o.order_id = oi.order_id
JOIN products p 
    ON oi.product_id = p.product_id;
    
-- task 4 Total Sales by Store
SELECT 
    s.store_id,
    s.store_name,
    SUM(oi.total_price) AS total_sales
FROM orders o
JOIN order_items oi 
    ON o.order_id = oi.order_id
JOIN stores s 
    ON o.store_id = s.store_id
GROUP BY s.store_id, s.store_name
ORDER BY total_sales DESC;

-- task 5 Top 5 Selling Products
SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p 
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- task 6 Customer Purchase Summary
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_items_purchased,
    SUM(oi.total_price) AS total_spent
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

--  task 7 Segment Customers by Total Spend
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(oi.total_price) AS total_spent,
    CASE 
        WHEN SUM(oi.total_price) < 1000 THEN 'Low'
        WHEN SUM(oi.total_price) BETWEEN 1000 AND 5000 THEN 'Medium'
        ELSE 'High'
    END AS spending_segment
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- task 8 Staff Performance Analysis
SELECT 
    st.staff_id,
    st.first_name,
    st.last_name,
    SUM(oi.total_price) AS total_revenue_generated
FROM staffs st
JOIN orders o 
    ON st.staff_id = o.staff_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY st.staff_id, st.first_name, st.last_name
ORDER BY total_revenue_generated DESC;

-- task 9 Stock Alert Query
SELECT 
    s.store_name,
    p.product_name,
    st.quantity
FROM stocks st
JOIN stores s 
    ON st.store_id = s.store_id
JOIN products p 
    ON st.product_id = p.product_id
WHERE st.quantity < 10
ORDER BY st.quantity ASC;


