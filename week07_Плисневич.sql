-- добавить 10% к текущей сумме денег для опредленных парней
UPDATE boyfriend 
SET money_amount = money_amount * 1.10 
WHERE name IN ('Nikita', 'John', 'Ivan Petrov');

-- добавить подарок на 10 свидание
INSERT INTO gifts (details_id, date_id, gift, price) 
VALUES (10, 10, 'Box of macarons', 35);

-- добавить 1 балл за активность на свидании для парня с score_id = 3
UPDATE matches 
SET act_score = act_score + 1 
WHERE score_id = 3;

-- транзакция для добавления нового парня и внесения информации по его баллам
BEGIN;
INSERT INTO boyfriend (name, birth_date, money_amount) 
VALUES ('Arthur', '2001-04-12', 45000);
INSERT INTO matches (score_id, form_score, date_score, act_score, gift_score, interest_score) 
VALUES (41, 8, 7, 9, 6, 8);
INSERT INTO accept (bf_id, is_liked) 
VALUES (41, TRUE);
COMMIT;

-- представление: все оценки парня
CREATE VIEW view_boyfriend_scores AS
SELECT
    b.name,
    m.form_score,
    m.date_score,
    m.act_score,
    m.gift_score,
    m.interest_score,
    m.total_score
FROM boyfriend b
INNER JOIN matches m ON b.score_id = m.score_id;
-- просмотр
SELECT * FROM view_boyfriend_scores;

-- представление: просмотр информации по подаркам
CREATE VIEW view_all_gifts_info AS
SELECT
    g.gift,
    g.price,
    dd.place,
    b.name
FROM boyfriend b
JOIN date d ON b.bf_id = d.bf_id
JOIN date_details dd ON d.date_id = dd.date_id
RIGHT JOIN gifts g ON dd.details_id = g.details_id;
-- просмотр
SELECT * FROM view_all_gifts_info;