# Write your MySQL query statement below
WITH sub AS ((
    SELECT requester_id FROM RequestAccepted
)
UNION ALL
(
    SELECT accepter_id FROM RequestAccepted
)),
max_count AS (
    SELECT COUNT(requester_id) as count
    FROM sub
    GROUP BY requester_id
    ORDER BY COUNT(requester_id) DESC
    LIMIT 1
)
SELECT requester_id AS id, COUNT(requester_id) AS num
FROM sub
GROUP BY requester_id
HAVING COUNT(requester_id) = (SELECT count FROM max_count);
