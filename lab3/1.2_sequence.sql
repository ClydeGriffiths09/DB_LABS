-- Интервал между началами последовательных выступлений одного спикера.
WITH events AS (
    SELECT id, speaker_id, title, start_time,
           LAG(start_time) OVER (PARTITION BY speaker_id ORDER BY start_time, id) AS previous_start
    FROM sessions WHERE speaker_id IS NOT NULL
)
SELECT *, start_time - previous_start AS start_interval
FROM events ORDER BY speaker_id, start_time, id;
