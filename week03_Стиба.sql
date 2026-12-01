-- выборка понравившихся парней
SELECT * FROM accept 
WHERE is_liked = TRUE;

-- парни, которые родились между 1990 и 2000 или у которых количество денег больше миллиона
SELECT name, birth_date, money_amount FROM boyfriend
WHERE (birth_date >= '1990-01-01' AND birth_date < '2000-01-01')
OR money_amount > 1000000;

-- парни, у которых в имени есть 67 или 76
SELECT bf_id, name FROM boyfriend 
WHERE name LIKE '%67%' 
OR name LIKE '%76%';

-- вывод score_id, отсортировано по убыванию общего балла
SELECT score_id, total_score FROM matches
ORDER BY total_score;

-- вывод максимального и минимального количества денег
SELECT MAX(money_amount) AS richest,
       MIN(money_amount) AS poorest
FROM boyfriend;