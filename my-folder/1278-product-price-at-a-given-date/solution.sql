# Write your MySQL query statement below
WITH max_dates AS (
    SELECT product_id, MAX(change_date) as max_date
    FROM Products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
)
SELECT
    p.product_id,
    p.new_price AS price
FROM Products p
JOIN max_dates m ON p.change_date = m.max_date AND p.product_id = m.product_id

UNION ALL

SELECT
    product_id,
    10 AS price
FROM Products
GROUP BY product_id
HAVING MIN(change_date) > '2019-08-16';

