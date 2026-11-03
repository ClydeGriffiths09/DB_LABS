-- 1. Подробная информация об отзывах, сессиях, конференциях и спикерах
SELECT 
    a.first_name || ' ' || a.last_name AS attendee_name,
    c.name AS conference_name,
    s.title AS session_title,
    sp.first_name || ' ' || sp.last_name AS speaker_name,
    r.rating,
    r.comment
FROM reviews r
JOIN attendees a ON r.attendee_id = a.id
JOIN sessions s ON r.session_id = s.id
JOIN conferences c ON s.conference_id = c.id
LEFT JOIN speakers sp ON s.speaker_id = sp.id;

-- 2. Конференции, у которых нет ни сессий, ни регистраций
SELECT 
    c.id,
    c.name,
    c.start_date,
    c.status
FROM conferences c
LEFT JOIN sessions s ON c.id = s.conference_id
LEFT JOIN registrations r ON c.id = r.conference_id
WHERE s.id IS NULL AND r.id IS NULL;

-- 3. Участники, посетившие завершённую конференцию и оставившие высокую оценку
SELECT DISTINCT
    a.id,
    a.first_name,
    a.last_name,
    c.name AS conference_name
FROM attendees a
JOIN registrations r ON a.id = r.attendee_id
JOIN conferences c ON r.conference_id = c.id
JOIN reviews rev ON a.id = rev.attendee_id
JOIN sessions s ON rev.session_id = s.id AND s.conference_id = c.id
WHERE c.status = 'completed'
  AND r.status = 'attended'
  AND rev.rating >= 4;