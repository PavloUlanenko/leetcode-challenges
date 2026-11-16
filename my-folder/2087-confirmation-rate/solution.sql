# Write your MySQL query statement below
WITH aggregated AS (
    SELECT user_id, COUNT(user_id), ROUND(SUM(
        CASE
            WHEN action = 'timeout' THEN 0
            ELSE 1
        END
    ) / COUNT(user_id), 2) AS total
    FROM Confirmations
    GROUP BY user_id
)
SELECT s.user_id, COALESCE(a.total, 0) AS confirmation_rate
FROM Signups s
LEFT JOIN aggregated a USING (user_id);
