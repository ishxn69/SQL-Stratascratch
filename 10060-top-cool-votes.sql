--window function to select max
WITH max_cool_votes AS (
SELECT MAX(cool) as max_cool
from yelp_reviews)
SELECT y.business_name, y.review_text
FROM yelp_reviews y
JOIN max_cool_votes mcv
ON y.cool = mcv.max_cool; -- join cool on max_cool
