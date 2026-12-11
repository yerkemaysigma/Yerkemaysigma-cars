-- CASE 09: SELECT тапсырмалары 96–110
-- Барлық сұраулар тек SELECT; деректерді өзгертпейді.

-- 96) Орташа төлемнен жоғары төлемдер (подзапрос)
SELECT payment_id, amount
FROM payments
WHERE amount > (SELECT AVG(amount) FROM payments);

-- 97) Ең қымбат санаттағы көліктер (подзапрос)
SELECT plate_number
FROM cars
WHERE category_id = (SELECT category_id FROM car_categories
                     ORDER BY daily_rate DESC LIMIT 1);

-- 98) Ең көп жүрген көлік
SELECT plate_number, mileage FROM cars
WHERE mileage = (SELECT MAX(mileage) FROM cars);

-- 99) Жалдау ұзақтығы (күнмен)
SELECT rental_id, end_date - start_date AS planned_days FROM rentals;

-- 100) Кешіктіріп қайтарылған жалдаулар (return_date > end_date)
SELECT rental_id, end_date, return_date, return_date - end_date AS late_days
FROM rentals
WHERE return_date > end_date;

-- 101) Жалдау төлемі толық жабылды ма (total vs paid)
SELECT r.rental_id, r.total_amount,
       COALESCE(SUM(p.amount),0) AS paid,
       r.total_amount - COALESCE(SUM(p.amount),0) AS debt
FROM rentals r
LEFT JOIN payments p ON p.rental_id = r.rental_id
GROUP BY r.rental_id, r.total_amount
ORDER BY r.rental_id;

-- 102) Қарыздары бар жалдаулар (debt > 0)
SELECT r.rental_id, r.total_amount - SUM(p.amount) AS debt
FROM rentals r JOIN payments p ON p.rental_id = r.rental_id
GROUP BY r.rental_id, r.total_amount
HAVING r.total_amount - SUM(p.amount) > 0;

-- 103) Клиенттің жасы (жыл)
SELECT full_name, EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date)) AS age
FROM customers;

-- 104) Көліктің жасы (жыл)
SELECT plate_number, EXTRACT(YEAR FROM CURRENT_DATE) - year AS car_age
FROM cars ORDER BY car_age DESC;

-- 105) Полисі 2027 жылдың соңына дейін жарамды көліктер
SELECT car_id, policy_number, end_date
FROM insurance WHERE end_date >= '2027-12-01';

-- 106) Жалдаулар саны айлар бойынша
SELECT EXTRACT(MONTH FROM start_date) AS month, COUNT(*) AS cnt
FROM rentals GROUP BY EXTRACT(MONTH FROM start_date) ORDER BY month;

-- 107) Түскен табыс айлар бойынша (төлем күні)
SELECT EXTRACT(MONTH FROM paid_at) AS month, SUM(amount) AS revenue
FROM payments GROUP BY EXTRACT(MONTH FROM paid_at) ORDER BY month;

-- 108) Тәуліктік баға + 10% жоғарылатқан баға
SELECT name, daily_rate, daily_rate * 1.10 AS rate_plus_10
FROM car_categories;

-- 109) CASE: жүріс бойынша көлік деңгейі
SELECT plate_number, mileage,
       CASE WHEN mileage < 20000 THEN 'Жаңа'
            WHEN mileage < 50000 THEN 'Орташа'
            ELSE 'Көп жүрген' END AS level
FROM cars;

-- 110) CASE: жалдау сомасы бойынша санат
SELECT rental_id, total_amount,
       CASE WHEN total_amount < 200000 THEN 'Кіші'
            WHEN total_amount < 1000000 THEN 'Орташа'
            ELSE 'Үлкен' END AS size
FROM rentals;
