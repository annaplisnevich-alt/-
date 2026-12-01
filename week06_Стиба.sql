-- имя и его макс. балл
SELECT name, (SELECT total_score FROM matches WHERE matches.score_id = boyfriend.score_id) AS match_score FROM boyfriend;

-- средний балл за активность среди тех, кто лайкнут
SELECT AVG(act_score) AS avg_act_score_liked
FROM (
    SELECT act_score FROM matches 
    WHERE score_id IN (
        SELECT score_id FROM boyfriend 
        JOIN accept ON boyfriend.bf_id = accept.bf_id 
        WHERE is_liked = TRUE
    )
) AS liked_guys;

-- выборка лайкнутых парней
WITH Liked AS (
    SELECT bf_id FROM accept WHERE is_liked = TRUE
)
SELECT name FROM boyfriend WHERE bf_id IN (SELECT bf_id FROM Liked);

-- парни, чей общий балл выше среднего
WITH AvgScore AS (
    SELECT AVG(total_score) as avg_t FROM matches
)
SELECT name FROM boyfriend b
JOIN matches m ON b.score_id = m.score_id
WHERE m.total_score > (SELECT avg_t FROM AvgScore);

-- парни, родившиеся в тот же год, что и Nikita
SELECT name FROM boyfriend 
WHERE EXTRACT(YEAR FROM birth_date) IN (
    SELECT EXTRACT(YEAR FROM birth_date) FROM boyfriend WHERE name = 'Nikita'
);