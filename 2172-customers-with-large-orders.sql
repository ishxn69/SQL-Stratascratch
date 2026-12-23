select c.customer_id, c.customer_name 
from online_store_customers as c
where exists (
    select 1
    from online_store_orders as o
    where o.customer_id = c.customer_id and o.amount > 100 --correlated subquery
);
