
-- Blinkit SQL Data Analysis Project – 15 Questions


-- Section 1: Product Analysis
select*from products;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 1. What is the total number of unique products available in the dataset?

select count(distinct product_id) as 'Total Product' from products;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 2. How many products are available in each category?

select category , count(distinct product_name) as 'Product count' from products group by category;
-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 3. What is the average product price in each category?

select category , avg(price) as average_price from products group by category;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 4. What are the top 10 most expensive products?

select product_name,price from products order by price desc limit 10 ;
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 5. Which products have the highest profit margin percentage?

select distinct product_name ,margin_percentage from products order by margin_percentage desc limit 10 ;



-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------



-- Section 2: Order Analysis
select* from orders;
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 6. What is the total number of unique orders placed?

select count(distinct order_id)as 'total unique orders' from orders;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 7. What is the total revenue generated from all orders?

select sum(order_total)as total_Revenue from orders;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 8. What is the average order value?

select avg(order_total) as average_order_value from orders;
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 9. How many orders fall under each delivery status?

select delivery_status,count(order_id) as total_orders from orders group by delivery_status;
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 10. Which payment method generates the highest revenue?

select payment_method,sum(order_total) as total_revenue from orders group by payment_method order by total_revenue desc ;



-------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------


-- Section 3: Customer Analysis
select*from customers;
-------------------------------------------------------------------------------------------------------------------------------------------------------------


-- 11. How many customers belong to each customer segment?

select customer_segment,count(customer_id) from customers group by customer_segment;
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 12. Which customer segment has the highest average order value?

select customer_segment, avg(avg_order_value) from customers group by customer_segment
 order by avg(avg_order_value) desc;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Section 4: Advanced Business Analysis


--- 13. Who are the top 10 customers based on total spending?

select c.customer_id,c.customer_name,c.customer_segment,c.total_orders,sum(o.order_total) as total_spent
from customers c inner join orders o 
on c.customer_id=o.customer_id 
group by c.customer_id,c.customer_name,c.customer_segment 
order by total_spent desc limit 10;

-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 14. What is the average difference between promised and actual delivery time?

select avg(time_to_sec(timediff(actual_time,promised_time))/60) as average_difference from orders
 where delivery_status="Delivered" is not null;
 
-------------------------------------------------------------------------------------------------------------------------------------------------------------


-- 15. How does revenue change from month to month?

alter table orders
 modify order_date date;

SELECT 
  DATE_FORMAT(order_date, '%Y-%m') AS month,
  SUM(order_total) AS monthly_revenue,
  COUNT(*) AS total_orders,
  SUM(order_total) - LAG(SUM(order_total)) OVER (ORDER BY DATE_FORMAT(order_date, '%Y-%m')) AS revenue_difference
FROM orders
GROUP BY month
ORDER BY month;
-------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------


-- order_items and product analysis


-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 16. Which products have generated the highest total sales revenue?

select p.product_name,sum(oi.quantity*oi.unit_price) as total_revenue
from order_items oi inner join products p 
on oi.product_id=p.product_id
group by p.product_id,p.product_name
order by total_revenue desc limit 10; 
-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 17. Which products have sold the highest quantities?

select p.product_name,sum(oi.quantity) as total_quantity
from order_items oi inner join products p 
on p.product_id=oi.product_id
group by p.product_id,p.product_name
order by total_quantity desc limit 10;
-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 18. Which product categories generate the highest total revenue?

select p.category,sum(oi.quantity*oi.unit_price) as total_revenue
from order_items oi inner join products p 
on oi.product_id=p.product_id
group by p.category
order by total_revenue desc limit 10;
-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 19. What is the total quantity of products sold across all orders?

select sum(quantity) as total_quatity from order_items;
-------------------------------------------------------------------------------------------------------------------------------------------------------------
-- 20. What is the average number of items per order?

select avg(Total_items) as avg_items_per_order
from (select order_id,sum(quantity) as Total_items
from order_items  group by order_id) as order_summary;


-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 21. What are the most frequently purchased product categories?

select p.category,sum(oi.quantity)as Total_Quatity_Sold from 
order_items oi inner join products p
on p.product_id=oi.product_id
group by p.category
order by sum(oi.quantity) desc ;
