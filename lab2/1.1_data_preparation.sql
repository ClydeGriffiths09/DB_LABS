INSERT INTO conferences (name, start_date, end_date, location, status) VALUES
('Backend Meetup 2025', '2025-09-10', '2025-09-10', 'Москва, Лофт', 'completed'),
('Spring Boot Camp', '2026-05-15', '2026-05-16', 'Санкт-Петербург, Коворкинг', 'completed'),
('Data Engineering 2026', '2026-10-20', '2026-10-22', 'Москва, Сколково', 'active'),
('CyberSec Forum', '2026-11-05', '2026-11-06', 'Казань, Конгресс-холл', 'planned'),
('Frontend Conf', '2026-12-01', '2026-12-02', 'Онлайн', 'planned')
ON CONFLICT (name) DO NOTHING;


INSERT INTO speakers (first_name, last_name, email, organization) VALUES
('Олег', 'Тиньков', 'oleg@tinkoff.ru', 'Tinkoff'),
('Павел', 'Дуров', 'pavel@telegram.org', 'Telegram'),
('Екатерина', 'Смирнова', 'ekaterina@data.ru', NULL),
('Дмитрий', 'Соколов', 'dmitry@sec.ru', 'Kaspersky'),
('Анна', 'Каренина', 'anna@front.ru', 'Yandex'),
('Игорь', 'Безсессий', 'igor@none.ru', 'Freelance')
ON CONFLICT (email) DO NOTHING;


INSERT INTO attendees (first_name, last_name, email, registration_date)
SELECT 
    'Участник' || i, 
    'Фамилия' || i, 
    'user' || i || '@example.com',
    NOW() - (i || ' days')::INTERVAL
FROM generate_series(1, 55) AS i
ON CONFLICT (email) DO NOTHING;


INSERT INTO sessions (conference_id, speaker_id, title, room, start_time, end_time)
SELECT 
    (i % 4) + 1,
    CASE WHEN i % 8 = 0 THEN 6 ELSE (i % 5) + 1 END, 
    'Доклад №' || i || ': Современные подходы',
    'Зал ' || (i % 4 + 1),
    '2026-11-01 10:00:00+03'::timestamp + (i || ' hours')::INTERVAL,
    '2026-11-01 12:00:00+03'::timestamp + (i || ' hours')::INTERVAL
FROM generate_series(1, 40) AS i;


INSERT INTO registrations (attendee_id, conference_id, registration_date, status)
SELECT 
    a.id,
    c.id,
    NOW() - ((a.id + c.id) || ' days')::INTERVAL,
    CASE 
        WHEN (a.id + c.id) % 3 = 0 THEN 'cancelled'
        WHEN (a.id + c.id) % 3 = 1 THEN 'attended'
        ELSE 'registered'
    END
FROM attendees a
CROSS JOIN conferences c
WHERE a.id <= 15 AND c.id <= 4
ON CONFLICT (attendee_id, conference_id) DO NOTHING;


INSERT INTO reviews (session_id, attendee_id, rating, comment, created_at)
SELECT 
    (i % 40) + 1,
    i, -- attendee_id от 1 до 30, уникален в рамках этой вставки
    (i % 5) + 1, -- пограничные значения рейтинга (1 и 5)
    CASE WHEN i % 4 = 0 THEN NULL ELSE 'Отличный доклад, оценка ' || ((i % 5) + 1) END,
    NOW() - (i || ' days')::INTERVAL
FROM generate_series(1, 30) AS i
ON CONFLICT (session_id, attendee_id) DO NOTHING;