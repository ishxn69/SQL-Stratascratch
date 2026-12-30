-- what is the base data
-- what calculation depends on it
-- what filtering, joining comes after it? 
-- what final output comes after it? 

WITH orders_2026 AS (
  SELECT customer_id, amount
  FROM orders
  WHERE order_date >= '2026-01-01' AND order_date < '2027-01-01'
),
total_amount AS (
  SELECT customer_id, SUM(amount) AS customer_total
  FROM orders_2026
  GROUP BY customer_id
),
--customer name + total_amount
high_value_customers AS (
  SELECT c.customer_name, t.customer_total
  FROM customers c
  JOIN total_amount t
  ON c.customer_id = t.customer_id
  WHERE t.customer_total > 100
)
SELECT 
customer_name,
customer_total
FROM high_value_customers
ORDER BY customer_total DESC;

