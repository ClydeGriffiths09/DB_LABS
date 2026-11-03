-- Участники, которые посетили конференцию, но не оставили ни одного отзыва о её сессиях
SELECT DISTINCT
    a.first_name,
    a.last_name,
    c.name AS conference_name
FROM attendees a
JOIN registrations r ON a.id = r.attendee_id
JOIN conferences c ON r.conference_id = c.id
WHERE r.status = 'attended'
  AND NOT EXISTS (
      SELECT 1 
      FROM sessions s
      JOIN reviews rev ON s.id = rev.session_id
      WHERE s.conference_id = c.id 
        AND rev.attendee_id = a.id
  );