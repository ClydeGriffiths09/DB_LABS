-- Контрольные данные изолированы транзакцией; после проверки удаляются ROLLBACK.
BEGIN;
INSERT INTO conferences(name,start_date,end_date,location,status)
VALUES ('LAB3 CONTROL','2030-01-01','2030-01-02','Test','planned');
INSERT INTO speakers(first_name,last_name,email) VALUES ('Test','Speaker','lab3-control@example.invalid');
INSERT INTO attendees(first_name,last_name,email) VALUES ('Test','Attendee','lab3-control@example.invalid');
INSERT INTO sessions(conference_id,speaker_id,title,room,start_time,end_time)
SELECT c.id,sp.id,v.title,'Test',v.st::timestamptz,v.en::timestamptz
FROM conferences c CROSS JOIN speakers sp CROSS JOIN (VALUES
('LAB3 A','2030-01-01 10:00+03','2030-01-01 11:00+03'),
('LAB3 B','2030-01-01 10:00+03','2030-01-01 11:00+03'),
('LAB3 C','2030-01-01 12:00+03','2030-01-01 14:00+03')) v(title,st,en)
WHERE c.name='LAB3 CONTROL' AND sp.email='lab3-control@example.invalid';
INSERT INTO reviews(session_id,attendee_id,rating)
SELECT s.id,a.id,5 FROM sessions s CROSS JOIN attendees a
WHERE s.conference_id=(SELECT id FROM conferences WHERE name='LAB3 CONTROL')
AND s.title IN ('LAB3 A','LAB3 B') AND a.email='lab3-control@example.invalid';
SELECT title,avg_rating,rating_rank FROM lab3_session_rating WHERE conference_id=(SELECT id FROM conferences WHERE name='LAB3 CONTROL') ORDER BY title;
SELECT title,start_time-LAG(start_time) OVER (ORDER BY start_time,id) AS gap FROM sessions WHERE conference_id=(SELECT id FROM conferences WHERE name='LAB3 CONTROL') ORDER BY start_time,id;
WITH d AS (SELECT title,EXTRACT(EPOCH FROM end_time-start_time)/60 AS minutes FROM sessions WHERE conference_id=(SELECT id FROM conferences WHERE name='LAB3 CONTROL'))
SELECT title,minutes,SUM(minutes) OVER () AS total,ROUND(100*minutes/SUM(minutes) OVER (),2) AS pct FROM d ORDER BY title;
ROLLBACK;
