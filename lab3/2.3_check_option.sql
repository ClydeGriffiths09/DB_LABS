CREATE OR REPLACE VIEW lab3_planned_conferences AS
SELECT id,name,start_date,end_date,location,status FROM conferences
WHERE status='planned' WITH CHECK OPTION;
BEGIN;
DO $$
DECLARE target_id bigint;
BEGIN
    SELECT MIN(id) INTO target_id FROM lab3_planned_conferences;
    IF target_id IS NULL THEN RAISE EXCEPTION 'Нет planned конференций для теста'; END IF;
    UPDATE lab3_planned_conferences SET location='Контрольная площадка' WHERE id=target_id;
    RAISE NOTICE 'Успешное изменение конференции %', target_id;
    BEGIN
        UPDATE lab3_planned_conferences SET status='cancelled' WHERE id=target_id;
        RAISE EXCEPTION 'Ошибка теста: изменение не отклонено';
    EXCEPTION WHEN with_check_option_violation THEN
        RAISE NOTICE 'Ожидаемое отклонение: %', SQLERRM;
    END;
END $$;
SELECT id,location,status FROM lab3_planned_conferences WHERE id=(SELECT MIN(id) FROM lab3_planned_conferences);
ROLLBACK;