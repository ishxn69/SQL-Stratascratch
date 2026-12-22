--Because the second SELECT explicitly creates the reciprocal for every relationship found in the original table, and UNION combines them, the final output is guaranteed to include both (A, B) and (B, A) for every friendship existing in the source table. If (B, A) already existed in the original table, UNION (which removes duplicates by default) would simply include it once. But if (B, A) did not exist, the second SELECT creates it, and UNION adds it, thus ensuring symmetry.
SELECT
 user_id,
 friend_id
FROM
 google_friends_network
UNION
SELECT
 friend_id AS user_id, -- you don't need to use aliases, SQL always takes column names from the first select statement.
 user_id AS friend_id
FROM
 google_friends_network
