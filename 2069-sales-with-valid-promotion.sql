--Why this works? 
-- join leaves null where matching column is not found. So orders table still has the total number of rows it would before the join.
-- total orders is hence still the count of the total number of orders.
-- count(*) counts all values whether or not null is present.
-- count(promos.promotion_id) counts only non null values [when we use column name in count].
SELECT ((COUNT(promos.promotion_id) / CAST(COUNT(*) AS DECIMAL)) * 100) AS percentage
FROM online_orders AS orders
LEFT JOIN
    online_promotions AS promos
    ON orders.promotion_id = promos.promotion_id;
