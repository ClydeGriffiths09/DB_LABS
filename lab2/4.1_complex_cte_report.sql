-- "Какие конференции показывают наилучшее сочетание посещаемости и качества контента?"

WITH 
-- 1. Исходные данные → Промежуточные показатели по регистрациям
conference_registrations AS (
    SELECT 
        c.id AS conference_id,
        c.name AS conference_name,
        c.status,
        COUNT(r.id) AS total_registrations,
        SUM(CASE WHEN r.status = 'attended' THEN 1 ELSE 0 END) AS attended_registrations,
        SUM(CASE WHEN r.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_registrations
    FROM conferences c
    LEFT JOIN registrations r ON c.id = r.conference_id
    GROUP BY c.id, c.name, c.status
),

-- 2. Промежуточные показатели по сессиям и отзывам (качество контента)
session_quality AS (
    SELECT 
        s.conference_id,
        COUNT(DISTINCT s.id) AS session_count,
        COUNT(DISTINCT s.speaker_id) AS unique_speakers,
        ROUND(AVG(rev.rating)::NUMERIC, 2) AS avg_rating,
        COUNT(rev.id) AS total_reviews
    FROM sessions s
    LEFT JOIN reviews rev ON s.id = rev.session_id
    GROUP BY s.conference_id
),

-- 3. Агрегация показателей на уровне конференции
conference_metrics AS (
    SELECT 
        cr.conference_id,
        cr.conference_name,
        cr.status,
        cr.total_registrations,
        cr.attended_registrations,
        cr.cancelled_registrations,
        ROUND(
            (cr.attended_registrations::NUMERIC / NULLIF(cr.total_registrations, 0)) * 100, 
            1
        ) AS attendance_rate_percent,
        COALESCE(sq.session_count, 0) AS session_count,
        COALESCE(sq.unique_speakers, 0) AS unique_speakers,
        sq.avg_rating,
        COALESCE(sq.total_reviews, 0) AS total_reviews
    FROM conference_registrations cr
    LEFT JOIN session_quality sq ON cr.conference_id = sq.conference_id
),

-- 4. Итоговый отчёт с вычислением "индекса эффективности"
final_report AS (
    SELECT 
        cm.conference_name,
        cm.status,
        cm.total_registrations,
        cm.attended_registrations,
        cm.cancelled_registrations,
        cm.attendance_rate_percent,
        cm.session_count,
        cm.unique_speakers,
        cm.avg_rating,
        cm.total_reviews,
        ROUND(
            (COALESCE(cm.attended_registrations, 0)::NUMERIC / 10.0) + 
            (COALESCE(cm.avg_rating, 0) * 2.0), 
            2
        ) AS efficiency_index
    FROM conference_metrics cm
)
SELECT * FROM final_report
WHERE total_registrations > 0 OR session_count > 0
ORDER BY efficiency_index DESC, attendance_rate_percent DESC;