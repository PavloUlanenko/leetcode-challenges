# Write your MySQL query statement below
WITH min_year AS (
    SELECT
        product_id,
        MIN(year) AS year
    FROM Sales
    GROUP BY product_id
)
SELECT
    s.product_id,
    s.year AS first_year, s.quantity, s.price
FROM Sales s
JOIN min_year m ON s.product_id = m.product_id AND s.year = m.year;
