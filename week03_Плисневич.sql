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