# Write your MySQL query statement below
SELECT
    id,
    (
        CASE
            WHEN id%2 = 0 THEN LAG(student, 1) OVER (ORDER BY id ASC)
            ELSE COALESCE(LEAD(student, 1) OVER (ORDER BY id ASC), student)
        END
    ) AS student
FROM Seat;
