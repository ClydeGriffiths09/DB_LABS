CREATE MATERIALIZED VIEW IF NOT EXISTS lab3_conference_stats AS
WITH ss AS (
    SELECT conference_id, COUNT(*) AS session_count,
           SUM(EXTRACT(EPOCH FROM(end_time-start_time))/60) AS total_minutes
    FROM sessions GROUP BY conference_id
), rr AS (
    SELECT conference_id, COUNT(*) FILTER (WHERE status='registered') AS registered_count,
           COUNT(*) FILTER (WHERE status='attended') AS attended_count
    FROM registrations GROUP BY conference_id
), rv AS (
    SELECT s.conference_id, COUNT(r.id) AS review_count, AVG(r.rating) AS avg_rating
    FROM sessions s JOIN reviews r ON r.session_id=s.id GROUP BY s.conference_id
)
SELECT c.id AS conference_id,c.name,COALESCE(ss.session_count,0) AS session_count,
       COALESCE(ss.total_minutes,0) AS total_minutes,
       COALESCE(rr.registered_count,0) AS registered_count,
       COALESCE(rr.attended_count,0) AS attended_count,
       COALESCE(rv.review_count,0) AS review_count,rv.avg_rating
FROM conferences c LEFT JOIN ss ON ss.conference_id=c.id
LEFT JOIN rr ON rr.conference_id=c.id LEFT JOIN rv ON rv.conference_id=c.id;
CREATE UNIQUE INDEX IF NOT EXISTS lab3_stats_id ON lab3_conference_stats(conference_id);
REFRESH MATERIALIZED VIEW lab3_conference_stats;
SELECT * FROM lab3_conference_stats ORDER BY conference_id;