-- Доля доклада в суммарной длительности всех докладов конференции.
WITH durations AS (
    SELECT id, conference_id, title,
           EXTRACT(EPOCH FROM (end_time-start_time))/60 AS minutes
    FROM sessions
), totals AS (
    SELECT *, SUM(minutes) OVER (PARTITION BY conference_id) AS total_minutes
    FROM durations
)
SELECT *, ROUND(100*minutes/NULLIF(total_minutes,0),2) AS share_pct
FROM totals ORDER BY conference_id,id;