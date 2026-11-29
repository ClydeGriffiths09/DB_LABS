CREATE OR REPLACE VIEW lab3_schedule AS
SELECT s.id AS session_id, c.id AS conference_id, c.name AS conference_name,
       c.status AS conference_status, s.title, s.room, s.start_time, s.end_time,
       sp.id AS speaker_id, concat_ws(' ',sp.first_name,sp.last_name) AS speaker_name
FROM sessions s JOIN conferences c ON c.id=s.conference_id
LEFT JOIN speakers sp ON sp.id=s.speaker_id;
SELECT * FROM lab3_schedule ORDER BY session_id;
-- Изменение видно сразу; исходные данные сохраняются.
BEGIN;
UPDATE sessions SET room='Контрольный зал' WHERE id=(SELECT MIN(id) FROM sessions);
SELECT session_id,room FROM lab3_schedule WHERE session_id=(SELECT MIN(id) FROM sessions);
ROLLBACK;