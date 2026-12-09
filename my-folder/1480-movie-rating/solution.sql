# Write your MySQL query statement below
WITH combined AS (
    SELECT
        m.movie_id,
        m.title,
        u.user_id,
        u.name,
        mr.rating,
        mr.created_at
    FROM MovieRating mr
    JOIN Movies m USING (movie_id)
    JOIN Users u USING (user_id)
)
(
    SELECT name AS results
    FROM combined
    GROUP BY name
    ORDER BY COUNT(*) DESC, name
    LIMIT 1
)
UNION ALL
(
    SELECT
        title AS results
    FROM combined
    WHERE created_at > '2020-01-31' AND created_at < '2020-03-1'
    GROUP BY title
    ORDER BY AVG(rating) DESC, title
    LIMIT 1
);
