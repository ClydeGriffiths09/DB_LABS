-- Рейтинг докладов внутри конференции по средней оценке.
CREATE OR REPLACE VIEW lab3_session_rating AS
WITH scores AS (
    SELECT s.id AS session_id, s.conference_id, s.title,
           COUNT(r.id) AS review_count, AVG(r.rating) AS avg_rating
    FROM sessions s LEFT JOIN reviews r ON r.session_id = s.id
    GROUP BY s.id
)
SELECT *, CASE WHEN avg_rating IS NOT NULL THEN
    DENSE_RANK() OVER (PARTITION BY conference_id ORDER BY avg_rating DESC NULLS LAST)
END AS rating_rank
FROM scores;
SELECT * FROM lab3_session_rating ORDER BY conference_id, rating_rank NULLS LAST, session_id;