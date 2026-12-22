select stars, count(business_name) AS n_entries
from yelp_reviews
group by stars
order by stars asc;
