-- общее количество парней
SELECT COUNT(*) AS total_boyfriends FROM boyfriend;

-- общая сумма денег всех парней
SELECT SUM(money_amount) AS total_money FROM boyfriend;

-- GROUP BY по двум столбцам (тип подарка и его цена)
SELECT gift, price, COUNT(*) AS times_gifted FROM gifts
GROUP BY gift, price
ORDER BY price DESC;

-- количество парней с деньгами > 10000 по годам
SELECT EXTRACT(YEAR FROM birth_date) AS birth_year, COUNT(*) AS rich_guys FROM boyfriend
WHERE money_amount > 10000
GROUP BY birth_year
ORDER BY rich_guys DESC;

-- года рождения, где средний балл за анкету (form_score) > 5 
SELECT EXTRACT(YEAR FROM boyfriend.birth_date) AS birth_year, AVG(matches.form_score) AS avg_form FROM boyfriend
JOIN matches ON boyfriend.score_id = matches.score_id
GROUP BY birth_year
HAVING AVG(matches.form_score) > 5
ORDER BY avg_form DESC;