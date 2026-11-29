-- Демонстрация устаревания и обновления снимка без сохранения тестовых изменений.
BEGIN;
UPDATE conferences SET name=name || ' [lab3 refresh]' WHERE id=(SELECT MIN(id) FROM conferences);
SELECT c.name AS actual_name,m.name AS cached_name FROM conferences c
JOIN lab3_conference_stats m ON m.conference_id=c.id WHERE c.id=(SELECT MIN(id) FROM conferences);
REFRESH MATERIALIZED VIEW lab3_conference_stats;
SELECT c.name AS actual_name,m.name AS cached_name FROM conferences c
JOIN lab3_conference_stats m ON m.conference_id=c.id WHERE c.id=(SELECT MIN(id) FROM conferences);
ROLLBACK;
-- Рабочая команда обновления (вне тестовой транзакции):
REFRESH MATERIALIZED VIEW CONCURRENTLY lab3_conference_stats;