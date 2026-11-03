-- Сессии, средний рейтинг которых выше среднего рейтинга по их конференции
WITH session_ratings AS (
    SELECT 
        s.id AS session_id,
        s.title,
        c.id AS conference_id,
        c.name AS conference_name,
        AVG(rev.rating) AS avg_session_rating
    FROM sessions s
    JOIN conferences c ON s.conference_id = c.id
    JOIN reviews rev ON s.id = rev.session_id
    GROUP BY s.id, s.title, c.id, c.name
),
conference_avg_ratings AS (
    SELECT 
        conference_id,
        AVG(avg_session_rating) AS avg_conf_rating
    FROM session_ratings
    GROUP BY conference_id
)
SELECT 
    sr.conference_name,
    sr.title,
    sr.avg_session_rating,
    car.avg_conf_rating
FROM session_ratings sr
JOIN conference_avg_ratings car ON sr.conference_id = car.conference_id
WHERE sr.avg_session_rating > car.avg_conf_rating;