-- Участники, зарегистрировавшиеся на конференцию раньше среднего времени регистрации на эту же конференцию
SELECT 
    a.first_name,
    a.last_name,
    c.name AS conference_name,
    r.registration_date
FROM attendees a
JOIN registrations r ON a.id = r.attendee_id
JOIN conferences c ON r.conference_id = c.id
WHERE EXTRACT(EPOCH FROM r.registration_date) < (
    SELECT AVG(EXTRACT(EPOCH FROM r2.registration_date)) 
    FROM registrations r2 
    WHERE r2.conference_id = c.id
)
ORDER BY c.name, r.registration_date;