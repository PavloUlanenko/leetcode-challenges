# Write your MySQL query statement below
WITH running_sum AS (
    SELECT
        person_id,
        person_name,
        SUM(weight) OVER(ORDER BY turn) AS sum
    FROM Queue
)
SELECT person_name
FROM running_sum
WHERE sum <= 1000
ORDER BY sum DESC
LIMIT 1;
