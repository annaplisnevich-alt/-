-- вывести имена парней и общий балл
SELECT b.name, m.total_score
FROM boyfriend b
INNER JOIN matches m ON b.score_id = m.score_id;

-- вывести места свиданий и имена парней
SELECT dd.place, b.name
FROM boyfriend b
RIGHT JOIN date_details dd ON b.bf_id = dd.bf_id;

-- показать имя парня, место свидания и подарок
SELECT b.name, dd.place, g.gift
FROM boyfriend b
JOIN date_details dd ON b.bf_id = dd.bf_id
JOIN gifts g ON dd.details_id = g.details_id;

-- парни, которых лайкнули, и стоимость их подарков
SELECT b.name, g.price
FROM boyfriend b
JOIN accept a ON b.bf_id = a.bf_id
JOIN date d ON b.bf_id = d.bf_id
JOIN gifts g ON d.date_id = g.date_id
WHERE a.is_liked = TRUE;

-- активности и подарки в один общий список без дубликатов.
SELECT activity AS event_text FROM date_details
UNION
SELECT gift AS event_text FROM gifts;