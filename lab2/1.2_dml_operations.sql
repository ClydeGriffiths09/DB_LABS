DELETE FROM sessions 
WHERE conference_id IN (SELECT id FROM conferences WHERE name = 'DML Test Conf');

DELETE FROM conferences WHERE name = 'DML Test Conf';
DELETE FROM speakers WHERE email = 'ivan.test@dml.ru';

-- 1. Добавление новой сущности и связанных с ней записей с помощью INSERT
INSERT INTO conferences (name, start_date, end_date, location, status) 
VALUES ('DML Test Conf', '2026-12-25', '2026-12-26', 'Москва, Тестовый зал', 'planned');

INSERT INTO speakers (first_name, last_name, email, organization) 
VALUES ('Иван', 'Тестов', 'ivan.test@dml.ru', 'TestCorp');

INSERT INTO sessions (conference_id, speaker_id, title, room, start_time, end_time)
VALUES (
    (SELECT id FROM conferences WHERE name = 'DML Test Conf'),
    (SELECT id FROM speakers WHERE email = 'ivan.test@dml.ru'),
    'Демонстрация DML операций',
    'Зал 99',
    '2026-12-25 10:00:00+03',
    '2026-12-25 11:30:00+03'
);

-- 2. Изменение состояния существующей операции через UPDATE
UPDATE registrations 
SET status = 'cancelled'
WHERE attendee_id = 1 AND conference_id = 1;

-- 3. Массовое изменение нескольких записей по содержательному условию
UPDATE speakers
SET organization = 'Не указана'
WHERE organization IS NULL;

-- 4. Удаление записи с помощью DELETE с учётом существующих ограничений целостности
DELETE FROM sessions 
WHERE conference_id IN (SELECT id FROM conferences WHERE name = 'DML Test Conf');

DELETE FROM conferences WHERE name = 'DML Test Conf';
DELETE FROM speakers WHERE email = 'ivan.test@dml.ru';

-- 5. Демонстрация отмены изменений с помощью ROLLBACK
BEGIN;
    INSERT INTO attendees (first_name, last_name, email) 
    VALUES ('Отменяемый', 'Пользователь', 'rollback.demo@test.com');
ROLLBACK;