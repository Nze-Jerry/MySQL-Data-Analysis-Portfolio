-- 1. Overall completed-order revenue and average order value
SELECT COUNT(DISTINCT o.order_id) AS completed_orders, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue, ROUND(SUM(i.quantity*i.unit_price)/NULLIF(COUNT(DISTINCT o.order_id),0),2) AS average_order_value FROM orders o JOIN order_items i ON o.order_id=i.order_id WHERE o.status='completed';
-- 2. Category revenue
SELECT p.category, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue FROM orders o JOIN order_items i ON o.order_id=i.order_id JOIN products p ON i.product_id=p.product_id WHERE o.status='completed' GROUP BY p.category ORDER BY revenue DESC;
-- 3. Monthly trend (ISO date string works in MySQL and SQLite)
SELECT SUBSTR(o.order_date,1,7) AS order_month, COUNT(DISTINCT o.order_id) AS orders_count, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue FROM orders o JOIN order_items i ON o.order_id=i.order_id WHERE o.status='completed' GROUP BY SUBSTR(o.order_date,1,7) ORDER BY order_month;
-- 4. Customers with multiple completed orders using a CTE
WITH customer_orders AS (SELECT customer_id, COUNT(*) AS completed_orders FROM orders WHERE status='completed' GROUP BY customer_id) SELECT COUNT(*) AS purchasing_customers, SUM(CASE WHEN completed_orders>1 THEN 1 ELSE 0 END) AS repeat_customers FROM customer_orders;
-- 5. Rank products within each category using a window function
WITH product_sales AS (SELECT p.category,p.product_id,p.product_name,ROUND(SUM(i.quantity*i.unit_price),2) AS revenue FROM orders o JOIN order_items i ON o.order_id=i.order_id JOIN products p ON i.product_id=p.product_id WHERE o.status='completed' GROUP BY p.category,p.product_id,p.product_name), ranked AS (SELECT category,product_name,revenue,DENSE_RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS sales_rank FROM product_sales) SELECT category,product_name,revenue,sales_rank FROM ranked WHERE sales_rank<=2 ORDER BY category,sales_rank,product_name;
-- 6. Regional sales
SELECT c.region, COUNT(DISTINCT o.order_id) AS completed_orders, ROUND(SUM(i.quantity*i.unit_price),2) AS revenue FROM customers c JOIN orders o ON c.customer_id=o.customer_id JOIN order_items i ON o.order_id=i.order_id WHERE o.status='completed' GROUP BY c.region ORDER BY revenue DESC;
