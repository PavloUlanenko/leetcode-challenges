# Write your MySQL query statement below
WITH distinct_coords AS (
    SELECT i1.pid
    FROM Insurance i1
    GROUP BY i1.lat, i1.lon
    HAVING COUNT(i1.lat) = 1 AND COUNT(i1.lon) = 1
)
SELECT
    ROUND(SUM(tiv_2016), 2) AS tiv_2016
FROM distinct_coords
JOIN Insurance i1 USING (pid)
WHERE (
    SELECT COUNT(*)
    FROM Insurance i2
    WHERE i1.tiv_2015 = i2.tiv_2015
) > 1;
