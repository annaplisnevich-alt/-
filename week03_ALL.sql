-- Яна

-- парни, которые родились с 1992 по 1995 год
SELECT name, birth_date FROM boyfriend
WHERE birth_date BETWEEN '1992-01-01' AND '1995-12-31'; 

-- парни с количеством денег от 10000 до 50000
SELECT name, money_amount FROM boyfriend
WHERE money_amount BETWEEN 10000 AND 50000;

-- парни, у которых имя начинается на гласную
SELECT name FROM boyfriend
WHERE name LIKE 'A%'
OR name LIKE 'E%'
OR name LIKE 'I%'
OR name LIKE 'O%'
OR name LIKE 'U%';

-- вывод имени и количества денег, отсортировано по убыванию количества денег
SELECT name, money_amount FROM boyfriend 
ORDER BY money_amount DESC;

-- парни с длиной имени больше 6 и количеством денег болише 20к или те, кто родились в 1999
SELECT name, birth_date, money_amount FROM boyfriend
WHERE (LENGTH(name) > 6 AND money_amount > 20000)
   OR EXTRACT(YEAR FROM birth_date) = 1999;

-- score_id тех, у кого общий балл между 25 и 35
SELECT score_id, total_score FROM matches
WHERE total_score BETWEEN 25 AND 35

-- Ксюша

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

-- Аня

-- парни, у которых общий балл равен 4, 8 или 10
SELECT score_id, total_score FROM matches
WHERE total_score IN (4, 8, 10);

-- парни с количеством денег от 0 до 5000, отсортированы по убыванию
SELECT name, money_amount FROM boyfriend
WHERE money_amount BETWEEN 0 AND 5000
ORDER BY money_amount DESC;

-- имена, состоящие из 1 слова
SELECT name FROM boyfriend
WHERE name NOT LIKE '% %' 

-- количество полных лет парней в 2026 году
SELECT name, birth_date, (2026 - EXTRACT(YEAR FROM birth_date)) AS age_in_2026
FROM boyfriend;

-- парни, у которых в имени есть буква "а", но нет буквы "о"
SELECT name FROM boyfriend
WHERE name LIKE '%a%' AND name NOT LIKE '%o%'
ORDER BY name;



SELECT boyfriend.name, date.when_, date_details.place, date_details.activity FROM boyfriend
JOIN date ON boyfriend.bf_id = date.bf_id
JOIN date_details ON date.date_id = date_details.date_id
WHERE boyfriend.name = 'Nikita';

