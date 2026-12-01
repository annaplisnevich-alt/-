-- разница между деньгами парня и средней стоимостью подарка
SELECT name, money_amount, money_amount - (SELECT AVG(price) FROM gifts) AS diff_from_avg_gift FROM boyfriend;

-- считаем статистику по дорогим подаркам
WITH ExpensiveGifts AS (
    SELECT * FROM gifts WHERE price > 100
)
SELECT COUNT(*) AS count_expensive, AVG(price) AS avg_price FROM ExpensiveGifts;

-- находим парней, чьи общие баллы выше среднего, и выводим их имя, балл и средний балл по всей базе
WITH Stats AS (
    SELECT AVG(total_score) AS global_avg FROM matches
)
SELECT b.name, m.total_score, ROUND(s.global_avg, 2) AS average_score FROM boyfriend b
JOIN matches m ON b.score_id = m.score_id
CROSS JOIN Stats s
WHERE m.total_score > s.global_avg
ORDER BY m.total_score DESC;

-- парни, у которых есть оценка 10 хотя бы по 1 из критериев
SELECT name FROM boyfriend b
WHERE EXISTS (
    SELECT 1 FROM matches m 
    WHERE m.score_id = b.score_id 
    AND (m.form_score = 10 OR m.date_score = 10 OR m.act_score = 10 OR m.gift_score = 10 OR m.interest_score = 10)
);

-- парни, которые дарили подарки больше 100
SELECT name FROM boyfriend 
WHERE bf_id IN (
    SELECT d.bf_id FROM date d
    JOIN gifts g ON d.date_id = g.date_id
    WHERE g.price > 100
);

-- парни, которые не дарили подарки больше 100
SELECT name FROM boyfriend 
WHERE bf_id NOT IN (
    SELECT d.bf_id FROM date d
    JOIN gifts g ON d.date_id = g.date_id
    WHERE g.price > 100
);