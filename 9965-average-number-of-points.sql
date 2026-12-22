select year, qb, avg(game_points)
from qbstats_2015_2016
group by year, qb
order by qb, year desc;
