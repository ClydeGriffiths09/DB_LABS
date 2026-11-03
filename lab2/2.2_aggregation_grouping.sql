-- 1. Статистика по оценкам отзывов для каждой конференции (COUNT, AVG, MIN, MAX)
SELECT 
    c.name AS conference_name,
    COUNT(rev.id) AS total_reviews,
    ROUND(AVG(rev.rating), 2) AS avg_rating,
    MIN(rev.rating) AS min_rating,
    MAX(rev.rating) AS max_rating
FROM conferences c
JOIN sessions s ON c.id = s.conference_id
JOIN reviews rev ON s.id = rev.session_id
GROUP BY c.id, c.name
ORDER BY avg_rating DESC;

-- 2. Спикеры, проведшие > 1 сессии, со средней длительностью доклада > 60 минут 
SELECT 
    sp.first_name || ' ' || sp.last_name AS speaker_name,
    COUNT(s.id) AS session_count,
    ROUND(AVG(EXTRACT(EPOCH FROM (s.end_time - s.start_time)) / 60), 2) AS avg_duration_minutes
FROM speakers sp
JOIN sessions s ON sp.id = s.speaker_id
GROUP BY sp.id, sp.first_name, sp.last_name
HAVING COUNT(s.id) > 1 
   AND AVG(EXTRACT(EPOCH FROM (s.end_time - s.start_time)) / 60) > 60;

-- 3. Сравнение количества регистраций по статусам и месяцам
SELECT 
    TO_CHAR(registration_date, 'YYYY-MM') AS reg_month,
    status,
    COUNT(id) AS registration_count,
    SUM(CASE WHEN status = 'attended' THEN 1 ELSE 0 END) AS attended_count
FROM registrations
GROUP BY TO_CHAR(registration_date, 'YYYY-MM'), status
ORDER BY reg_month DESC, registration_count DESC;