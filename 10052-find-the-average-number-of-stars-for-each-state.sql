select state, avg(stars) AS state_avg_stars 
from yelp_business
group by state;
