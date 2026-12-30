with monthly_revenue as (
  select date_trunc('month', order_date) as month, -- date_trunc is postgresql syntax
  sum(total_order_cost) as revenue
  from orders
  group by date_trunc('month', order_date)
)
select 
curr.month, 
curr.revenue as current_month,
prev.revenue as previous_month,
curr.revenue - prev.revenue as change
from 
monthly_revenue curr
left join 
monthly_revenue prev
-- interval is postgresql syntax
on curr.month = prev.month + interval '1 month'
order by curr.month;
