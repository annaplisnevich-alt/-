-- Ксюша

-- вывести имена парней и общий балл
SELECT b.name, m.total_score FROM boyfriend b
INNER JOIN matches m ON b.score_id = m.score_id;

-- вывести места свиданий и имена парней
SELECT dd.place, b.name FROM boyfriend b
RIGHT JOIN date_details dd ON b.bf_id = dd.bf_id;

-- показать имя парня, место свидания и подарок
SELECT b.name, dd.place, g.gift FROM boyfriend b 
JOIN date_details dd ON b.bf_id = dd.bf_id
JOIN gifts g ON dd.details_id = g.details_id;

-- парни, которых лайкнули, и стоимость их подарков
SELECT b.name, g.price FROM boyfriend b
JOIN accept a ON b.bf_id = a.bf_id
JOIN date d ON b.bf_id = d.bf_id
JOIN gifts g ON d.date_id = g.date_id
WHERE a.is_liked = TRUE;

-- активности и подарки в один общий список без дубликатов.
SELECT activity AS event_text FROM date_details
UNION
SELECT gift AS event_text FROM gifts;

-- Яна

-- вывести парней и все подарки, которые они дарили
SELECT b.name, g.gift FROM boyfriend b
LEFT JOIN date d ON b.bf_id = d.bf_id
LEFT JOIN gifts g ON d.date_id = g.date_id;

-- показать парней и их статус (понравился/не понравился)
SELECT b.name, a.is_liked FROM boyfriend b
JOIN accept a ON b.bf_id = a.bf_id;

-- полная информация о свидании (имя, дата, место, активность, балл) из 4 таблиц
SELECT b.name, d.when_, dd.place, dd.activity, m.total_score FROM boyfriend b
JOIN date d ON b.bf_id = d.bf_id
JOIN date_details dd ON d.date_id = dd.date_id
JOIN matches m ON b.score_id = m.score_id;

-- вывод всех парней, кроме тех, у кого общий балл больше 35.
SELECT name FROM boyfriend
EXCEPT
SELECT b.name FROM boyfriend b
JOIN matches m ON b.score_id = m.score_id
WHERE m.total_score > 35;

-- парни, которые получили лайк и имеют больше 50 тысяч на счету
SELECT b.name FROM boyfriend b 
JOIN accept a ON b.bf_id = a.bf_id 
WHERE a.is_liked = TRUE
INTERSECT  
SELECT b.name FROM boyfriend b 
WHERE b.money_amount > 50000;

-- информация о свидании понравившихся парней
SELECT b.name, d.when_, dd.place, dd.activity FROM boyfriend b
JOIN accept a ON b.bf_id = a.bf_id
JOIN date d ON b.bf_id = d.bf_id
JOIN date_details dd ON d.date_id = dd.date_id
WHERE a.is_liked = TRUE;

-- Аня

-- вывод имени парня и всех его оценок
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

-- вывод имени парня, айди свидания и когда оно было
SELECT
    b.name,
    d.date_id,
    d.when_
FROM boyfriend b
LEFT JOIN date d ON b.bf_id = d.bf_id;

-- вывести подарки, их цену, место и имя парня
SELECT
    g.gift,
    g.price,
    dd.place,
    b.name
FROM boyfriend b
JOIN date d ON b.bf_id = d.bf_id
JOIN date_details dd ON d.date_id = dd.date_id
RIGHT JOIN gifts g ON dd.details_id = g.details_id;

-- показать все свидания (кто, когда, где, что делали) и подарки к ним, даже если подарка не было
SELECT
    b.name,
    d.when_,
    dd.place,
    dd.activity,
    g.gift,
    g.price
FROM boyfriend b
INNER JOIN date d ON b.bf_id = d.bf_id
INNER JOIN date_details dd ON d.date_id = dd.date_id
LEFT JOIN gifts g ON dd.details_id = g.details_id;

-- объединить парней с баллом больше 7 и парней с деньгами больше 200 в один список
SELECT b.name
FROM boyfriend b
JOIN matches m ON b.score_id = m.score_id
WHERE m.total_score > 7
UNION
SELECT b.name
FROM boyfriend b
WHERE b.money_amount > 200;