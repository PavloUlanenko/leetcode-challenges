# Write your MySQL query statement below
WITH sorted AS (
    SELECT
        visited_on
    FROM Customer
    WHERE visited_on >= (
        SELECT DATE_ADD(MIN(visited_on), INTERVAL 6 DAY)
        FROM Customer
    )
    GROUP BY visited_on
)
SELECT
    sorted.visited_on,
    (
        SELECT SUM(amount)
        FROM Customer
        WHERE visited_on BETWEEN DATE_SUB(sorted.visited_on, INTERVAL 6 DAY)
        AND sorted.visited_on
    ) AS amount,
    (
        SELECT ROUND(SUM(amount) / 7, 2)
        FROM Customer
        WHERE visited_on BETWEEN DATE_SUB(sorted.visited_on, INTERVAL 6 DAY)
        AND sorted.visited_on
    ) AS average_amount
FROM sorted
ORDER BY sorted.visited_on;
