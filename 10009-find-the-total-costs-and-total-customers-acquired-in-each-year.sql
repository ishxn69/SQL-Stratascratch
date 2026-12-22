select year, sum(money_spent) AS total_spend, sum(customers_acquired) AS total_customers_acquired 
from uber_advertising
group by year;
