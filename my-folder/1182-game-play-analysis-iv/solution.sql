# Write your MySQL query statement below
WITH min_login_date AS (
    SELECT player_id, MIN(event_date)
    FROM Activity
    GROUP BY player_id
)
-- select * from min_login_date;
SELECT
 ROUND(
    (
        COUNT(player_id)
        /
        (SELECT COUNT(DISTINCT player_id) FROM Activity)
    ),
    2
 ) AS fraction
FROM Activity a
WHERE (player_id, DATE_SUB(event_date, INTERVAL 1 DAY)) IN (SELECT * FROM min_login_date);
