# Write your MySQL query statement below
WITH sub AS (
    SELECT
        e1.reports_to AS employee_id,
        e2.name,
        COUNT(e1.reports_to) AS reports_count,
        ROUND(AVG(e1.age)) AS average_age
    FROM Employees e1
    LEFT JOIN Employees e2 ON e1.reports_to = e2.employee_id
    WHERE e1.reports_to IS NOT NULL
    GROUP BY e1.reports_to
)
SELECT
    *
FROM sub
ORDER BY employee_id;
