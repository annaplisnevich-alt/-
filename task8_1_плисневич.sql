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
