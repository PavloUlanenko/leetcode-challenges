# Write your MySQL query statement below
SELECT
    p.product_name,
    SUM(o.unit) AS unit
FROM Products p
RIGHT JOIN Orders o USING (product_id)
WHERE o.order_date >= '2020-02-01' AND o.order_date < '2020-03-01'
GROUP BY o.product_id
HAVING SUM(o.unit) >= 100;
