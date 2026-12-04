# Write your MySQL query statement below
WITH joined AS (
    SELECT
        t1.id,
        t1.num AS num1,
        t2.num AS num2,
        t3.num AS num3
    FROM Logs t1
    LEFT JOIN Logs t2 ON t2.id = t1.id + 1
    LEFT JOIN Logs t3 ON t3.id = t1.id + 2
)
SELECT DISTINCT
    num1 AS ConsecutiveNums
FROM joined
WHERE num1 = num2
  AND num2 = num3;
