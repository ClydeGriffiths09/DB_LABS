-- Представление создано в 1.1; выбираем лидеров с оценкой не ниже 4.
SELECT c.name, v.title, v.avg_rating, v.review_count, v.rating_rank
FROM lab3_session_rating v JOIN conferences c ON c.id=v.conference_id
WHERE v.rating_rank=1 AND v.avg_rating>=4
ORDER BY c.id,v.session_id;
