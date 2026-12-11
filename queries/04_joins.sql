-- CASE 09: SELECT тапсырмалары 71–95
-- Барлық сұраулар тек SELECT; деректерді өзгертпейді.

-- 71) Көліктер + модель аты
SELECT c.plate_number, m.name AS model
FROM cars c JOIN car_models m ON m.model_id = c.model_id;

-- 72) Модельдер + бренд аты
SELECT b.name AS brand, m.name AS model
FROM car_models m JOIN car_brands b ON b.brand_id = m.brand_id
ORDER BY b.name, m.name;

-- 73) Көліктер + санат аты және бағасы
SELECT c.plate_number, cc.name AS category, cc.daily_rate
FROM cars c JOIN car_categories cc ON cc.category_id = c.category_id;

-- 74) Көліктер + филиал қаласы
SELECT c.plate_number, b.city
FROM cars c JOIN branches b ON b.branch_id = c.branch_id;

-- 75) Қызметкерлер + филиал аты
SELECT e.full_name, e.position, b.name AS branch
FROM employees e JOIN branches b ON b.branch_id = e.branch_id;

-- 76) Жалдаулар + клиент аты
SELECT r.rental_id, cu.full_name, r.start_date, r.end_date
FROM rentals r JOIN customers cu ON cu.customer_id = r.customer_id;

-- 77) Жалдаулар + көлік нөмірі
SELECT r.rental_id, c.plate_number, r.total_amount
FROM rentals r JOIN cars c ON c.car_id = r.car_id;

-- 78) Жалдаулар + рәсімдеген қызметкер
SELECT r.rental_id, e.full_name AS employee, r.start_date
FROM rentals r JOIN employees e ON e.employee_id = r.employee_id;

-- 79) Төлемдер + жалдау статусы
SELECT p.payment_id, p.amount, r.status
FROM payments p JOIN rentals r ON r.rental_id = p.rental_id;

-- 80) Сақтандыру полисі + көлік нөмірі
SELECT c.plate_number, i.company, i.policy_number, i.end_date
FROM insurance i JOIN cars c ON c.car_id = i.car_id;

-- 81) Жөндеу + көлік нөмірі
SELECT c.plate_number, rp.description, rp.cost
FROM repairs rp JOIN cars c ON c.car_id = rp.car_id;

-- 82) ТҚ + көлік нөмірі
SELECT c.plate_number, mt.service_type, mt.service_date, mt.cost
FROM maintenance mt JOIN cars c ON c.car_id = mt.car_id;

-- 83) Айыппұл + клиент аты
SELECT cu.full_name, f.amount, f.description
FROM fines f
JOIN rentals r ON r.rental_id = f.rental_id
JOIN customers cu ON cu.customer_id = r.customer_id;

-- 84) Жалдау бөлшектері (тариф, күн саны)
SELECT rd.rental_id, rd.daily_rate, rd.days, rd.daily_rate * rd.days AS base_cost
FROM rental_details rd;

-- 85) Көлік: бренд + модель + нөмір
SELECT b.name || ' ' || m.name AS car, c.plate_number
FROM cars c
JOIN car_models m ON m.model_id = c.model_id
JOIN car_brands b ON b.brand_id = m.brand_id;

-- 86) Кім қандай көлікті жалдады
SELECT cu.full_name, b.name || ' ' || m.name AS car, r.start_date, r.end_date
FROM rentals r
JOIN customers cu ON cu.customer_id = r.customer_id
JOIN cars c ON c.car_id = r.car_id
JOIN car_models m ON m.model_id = c.model_id
JOIN car_brands b ON b.brand_id = m.brand_id
ORDER BY r.start_date;

-- 87) Қазір кімде қандай көлік (белсенді жалдау)
SELECT cu.full_name, c.plate_number, r.end_date
FROM rentals r
JOIN customers cu ON cu.customer_id = r.customer_id
JOIN cars c ON c.car_id = r.car_id
WHERE r.status = 'active';

-- 88) Әр клиенттің жалпы төлеген сомасы
SELECT cu.full_name, SUM(p.amount) AS paid_total
FROM customers cu
JOIN rentals r ON r.customer_id = cu.customer_id
JOIN payments p ON p.rental_id = r.rental_id
GROUP BY cu.full_name
ORDER BY paid_total DESC;

-- 89) Әр қызметкер қанша жалдау рәсімдеді
SELECT e.full_name, COUNT(r.rental_id) AS rentals_cnt
FROM employees e
LEFT JOIN rentals r ON r.employee_id = e.employee_id
GROUP BY e.full_name
ORDER BY rentals_cnt DESC;

-- 90) Әр филиалдағы көліктер саны (атымен)
SELECT b.name, COUNT(c.car_id) AS cars_cnt
FROM branches b
LEFT JOIN cars c ON c.branch_id = b.branch_id
GROUP BY b.name;

-- 91) Әр бренд бойынша көліктер саны
SELECT b.name AS brand, COUNT(c.car_id) AS cars_cnt
FROM car_brands b
JOIN car_models m ON m.brand_id = b.brand_id
LEFT JOIN cars c ON c.model_id = m.model_id
GROUP BY b.name
ORDER BY cars_cnt DESC;

-- 92) Әр санат бойынша көліктер саны
SELECT cc.name AS category, COUNT(c.car_id) AS cars_cnt
FROM car_categories cc
LEFT JOIN cars c ON c.category_id = cc.category_id
GROUP BY cc.name;

-- 93) Бір де бір рет жалданбаған көліктер
SELECT c.plate_number
FROM cars c LEFT JOIN rentals r ON r.car_id = c.car_id
WHERE r.rental_id IS NULL;

-- 94) Бір де бір рет жалдамаған клиенттер
SELECT cu.full_name
FROM customers cu LEFT JOIN rentals r ON r.customer_id = cu.customer_id
WHERE r.rental_id IS NULL;

-- 95) Жөндеуі болмаған көліктер
SELECT c.plate_number
FROM cars c LEFT JOIN repairs rp ON rp.car_id = c.car_id
WHERE rp.repair_id IS NULL;
