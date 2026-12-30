# Write your MySQL query statement below
WITH joined AS (
    SELECT
        e.id AS EmployeeId,
        e.name AS Employee,
        e.salary AS Salary,
        d.id AS DepartmentId,
        d.name AS Department,
        DENSE_RANK() OVER (
            PARTITION BY DepartmentId
            ORDER BY Salary DESC
        ) AS Ranking
    FROM Employee e
    JOIN Department d ON e.departmentId = d.id
)
SELECT
    Department,
    Employee,
    Salary
FROM joined
WHERE Ranking <= 3;
