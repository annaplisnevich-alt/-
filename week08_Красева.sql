-- индекс по суммарному баллу - ускоряет запросы по поиску значений в столбце общего балла
-- создает отсортированный список со всеми общими баллами и ссылками на их строки в таблице
CREATE INDEX idx_matches_total_score
ON matches(total_score);

-- имя и общий балл парня
CREATE OR REPLACE FUNCTION bf_name_and_score(p_bf_id int)
RETURNS TABLE(bf_name text, score int)
LANGUAGE plpgsql
STABLE --не меняет данные в таблицах
AS $$
BEGIN
    RETURN QUERY
    SELECT b.name, m.total_score
    FROM boyfriend b
    LEFT JOIN matches m ON b.score_id = m.score_id
    WHERE b.bf_id = p_bf_id;
END;
$$;
-- вызов функции
SELECT * FROM bf_name_and_score(1);

-- лайк всех парней со скором >= p_min
CREATE OR REPLACE PROCEDURE auto_like_high_scores(p_min int)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO accept (bf_id, is_liked)
    SELECT b.bf_id, TRUE -- значения, которые вставятся в таблицу
    FROM boyfriend b
    JOIN matches m ON b.score_id = m.score_id
    WHERE m.total_score >= p_min
    ON CONFLICT (bf_id) -- если парень уже добавлен в таблицу accept
    DO UPDATE SET is_liked = TRUE; -- обновляем его статус на "понравился"
END;
$$;
-- вызов процедуры
CALL auto_like_high_scores(30);

-- функция для триггера
-- авто-лайк при total_score >= 9
CREATE OR REPLACE FUNCTION trg_fn_auto_like()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_bf_id int; -- временно хранит айди парня, тк в таблице matches нет столбца с айди, а в accept есть
BEGIN
    IF NEW.total_score >= 9 THEN
        SELECT bf_id INTO v_bf_id -- вставляем айди парня, чтобы потом добавить его в таблтицу accept
        FROM boyfriend
        WHERE score_id = NEW.score_id; -- где айди по таблице баллов совпадает с новым (который только что вставили в таблицу с баллами)
        INSERT INTO accept (bf_id, is_liked)
        VALUES (v_bf_id, TRUE) -- добавляем айди из временной переменной, если его нет в таблице accept
        ON CONFLICT (bf_id) -- если значение айди уже существует в таблице, то обновляем статус
        DO UPDATE SET is_liked = TRUE;
    END IF;
    RETURN NEW; -- возвращаем новую строку
END;
$$;

-- триггер: проверка скора при INSERT/UPDATE в matches
CREATE TRIGGER trg_auto_like_high_score
AFTER INSERT OR UPDATE ON matches
FOR EACH ROW
EXECUTE FUNCTION trg_fn_auto_like();
