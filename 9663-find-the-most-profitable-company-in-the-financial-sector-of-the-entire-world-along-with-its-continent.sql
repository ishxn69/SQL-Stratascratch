WITH max_profit AS (
SELECT MAX(profits) AS profit
FROM forbes_global_2010_2014
where sector = 'Financials'
)

SELECT c.company, c.continent
from forbes_global_2010_2014 c
join
max_profit p
on c.profits = p.profit
WHERE sector = 'Financials';
