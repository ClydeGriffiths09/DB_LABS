-- Спикеры, у которых есть хотя бы одна сессия на активной или планируемой конференции
SELECT DISTINCT
    sp.first_name,
    sp.last_name,
    sp.organization
FROM speakers sp
WHERE EXISTS (
    SELECT 1 
    FROM sessions s
    JOIN conferences c ON s.conference_id = c.id
    WHERE s.speaker_id = sp.id
      AND c.status IN ('active', 'planned')
);