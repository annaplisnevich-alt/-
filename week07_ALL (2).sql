-- Яна

-- добавить нового парня с уникальным именем
INSERT INTO boyfriend (name, birth_date, money_amount) 
VALUES ('Leonid', '2001-05-15', 12000);

-- повышение баланса нового парня
UPDATE boyfriend 
SET money_amount = money_amount + 5000 
WHERE name = 'Leonid';

-- удалить парня по имени Leonid
DELETE FROM boyfriend 
WHERE name = 'Leonid';

-- транзакция: изменить баланс двух парней
BEGIN;
UPDATE boyfriend SET money_amount = money_amount - 10000 WHERE name = 'Nikita';
UPDATE boyfriend SET money_amount = money_amount + 10000 WHERE name = 'John';
COMMIT;

-- представление со всей информацией по свиданиям
CREATE VIEW view_full_date_info AS
SELECT b.name, d.when_, dd.place, dd.activity, m.total_score
FROM boyfriend b
JOIN date d ON b.bf_id = d.bf_id
JOIN date_details dd ON d.date_id = dd.date_id
JOIN matches m ON b.score_id = m.score_id;
-- просмотреть эту информацию
SELECT * FROM view_full_date_info;

-- представление о информации о свиданиях понравивштихся парней
CREATE VIEW view_liked_guys_dates AS
SELECT b.name, d.when_, dd.place, dd.activity
FROM boyfriend b
JOIN accept a ON b.bf_id = a.bf_id
JOIN date d ON b.bf_id = d.bf_id
JOIN date_details dd ON d.date_id = dd.date_id
WHERE a.is_liked = TRUE;
-- просмотр
SELECT * FROM view_liked_guys_dates;

-- Ксюша

-- добавить новый подарок для конкретного свидания
INSERT INTO gifts (details_id, date_id, gift, price) 
VALUES (5, 5, 'VIP backstage pass', 300);

-- изменить место свидания и активность парня с айди 39
UPDATE date_details 
SET place = 'Indoor cozy coffee shop', activity = 'Drinking hot chocolate and playing board games'
WHERE bf_id = 39;

-- перенести свидание на другую дату
UPDATE date 
SET when_ = '2026-09-01' 
WHERE date_id = 3;

-- транзакция с откатом назад
BEGIN;
DELETE FROM boyfriend WHERE name = 'Alexander';
ROLLBACK;

-- представление: имя парня, место свидания и подарок
CREATE VIEW view_date_gifts AS
SELECT b.name, dd.place, g.gift
FROM boyfriend b
JOIN date_details dd ON b.bf_id = dd.bf_id
JOIN gifts g ON dd.details_id = g.details_id;
-- просмотр представления
SELECT * FROM view_date_gifts;

-- представление: парни, которых лайкнули, и стоимость их подарков
CREATE VIEW view_liked_gifts AS
SELECT b.name, g.price
FROM boyfriend b
JOIN accept a ON b.bf_id = a.bf_id
JOIN date d ON b.bf_id = d.bf_id
JOIN gifts g ON d.date_id = g.date_id
WHERE a.is_liked = TRUE;
-- просмотр представления
SELECT * FROM view_liked_gifts;

-- Аня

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