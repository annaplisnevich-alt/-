-- среднее количество денег
SELECT AVG(money_amount) AS average_money FROM boyfriend;

-- парни, у которых общая сумма подарков больше 200
SELECT bf_id, SUM(price) AS total_gift_value FROM date_details
JOIN gifts ON date_details.details_id = gifts.details_id
GROUP BY bf_id
HAVING SUM(price) > 200
ORDER BY total_gift_value DESC;

-- года рождения, в которые родилось не менее 3 парней
SELECT EXTRACT(YEAR FROM birth_date) AS birth_year, COUNT(*) AS count FROM boyfriend
GROUP BY birth_year
HAVING COUNT(*) >= 3;

-- средний общий балл, округленный до сотых
SELECT ROUND(AVG(total_score), 2) AS average_total_score FROM matches;

-- общая стоимость подарков по каждому свиданию, отсортировано по убыванию общей стоимости 
SELECT date_id, SUM(price) AS total_price FROM gifts
GROUP BY date_id
ORDER BY total_price DESC;