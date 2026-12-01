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