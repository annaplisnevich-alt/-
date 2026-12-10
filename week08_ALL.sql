-- Ксюша

-- индекс по цене подарка (DESC)
CREATE INDEX idx_gifts_price_desc
ON gifts(price DESC);

-- сумма всех подарков парня
CREATE OR REPLACE FUNCTION bf_total_gifts_spent(p_bf_id bigint)
RETURNS bigint
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_total bigint;
BEGIN
    SELECT COALESCE(SUM(g.price), 0) INTO v_total
    FROM date d
    JOIN date_details dd ON d.date_id = dd.date_id
    JOIN gifts g ON dd.details_id = g.details_id
    WHERE d.bf_id = p_bf_id;

    RETURN v_total;
END;
$$;

-- скидка на все подарки в %
CREATE OR REPLACE PROCEDURE discount_gifts(p_percent numeric)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE gifts
    SET price = GREATEST(0, ROUND(price * (1 - p_percent / 100.0))::bigint)
    WHERE price IS NOT NULL;
END;
$$;

-- запрет удаления подарков < 100
CREATE OR REPLACE FUNCTION protect_cheap_gifts()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.price IS NOT NULL AND OLD.price < 100 THEN
        RAISE EXCEPTION 'Cannot delete gift % with price %', OLD.gift, OLD.price;
    END IF;
    RETURN OLD;
END;
$$;

-- триггер: проверка перед DELETE в gifts
CREATE TRIGGER trg_protect_gift_delete
BEFORE DELETE ON gifts
FOR EACH ROW
EXECUTE FUNCTION protect_cheap_gifts();

-- Яна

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

-- Аня

-- индекс по дате свидания
CREATE INDEX idx_date_when_period
ON date(when_);

-- возраст парня в годах
CREATE OR REPLACE FUNCTION bf_current_age(p_bf_id bigint)
RETURNS integer
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
    v_birth timestamp;
BEGIN
    SELECT birth_date INTO v_birth
    FROM boyfriend
    WHERE bf_id = p_bf_id;

    IF v_birth IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN EXTRACT(YEAR FROM AGE(v_birth))::integer;
END;
$$;

-- лайк парня (upsert в accept)
CREATE OR REPLACE PROCEDURE approve_boyfriend(p_bf_id bigint)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO accept (bf_id, is_liked)
    VALUES (p_bf_id, TRUE)
    ON CONFLICT (bf_id)
    DO UPDATE SET is_liked = TRUE;
END;
$$;

-- таблица лога свиданий
CREATE TABLE IF NOT EXISTS date_log (
    log_id bigserial PRIMARY KEY,
    bf_id bigint NOT NULL,
    date_id bigint NOT NULL,
    added_at timestamp DEFAULT now()
);

-- лог новой строки свидания
CREATE OR REPLACE FUNCTION log_new_date()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO date_log (bf_id, date_id)
    VALUES (NEW.bf_id, NEW.date_id);
    RETURN NEW;
END;
$$;

-- триггер: лог при INSERT в date
CREATE TRIGGER trg_log_new_date
AFTER INSERT ON date
FOR EACH ROW
EXECUTE FUNCTION log_new_date();

