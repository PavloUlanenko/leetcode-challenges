# Write your MySQL query statement below
WITH counts AS (
    SELECT
        (COUNT(
            CASE
                WHEN income < 20000 THEN 1
                ELSE NULL
            END
        )) AS low,
        (COUNT(
            CASE
                WHEN income >= 20000 AND income <= 50000 THEN 1
                ELSE NULL
            END
        )) AS med,
        (COUNT(
            CASE
                WHEN income > 50000 THEN 1
                ELSE NULL
            END
        )) AS high
    FROM Accounts
)
SELECT
 'High Salary' AS category,
 high AS accounts_count
FROM counts

UNION ALL

SELECT
 'Average Salary' AS category,
 med AS accounts_count
FROM counts

UNION ALL

SELECT
 'Low Salary' AS category,
 low AS accounts_count
FROM counts
