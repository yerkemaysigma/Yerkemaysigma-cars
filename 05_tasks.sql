-- ЖЕҢІЛ ТАПСЫРМАЛАР (тек SELECT — деректерді өзгертпейді)
-- Алдымен 01 -> 02 -> 03 файлдарын орындаңыз.

-- ============================================================
-- A. ЕҢ ЖЕҢІЛ: бір кестеден таңдау
-- ============================================================

-- 1) Барлық клиенттер
SELECT * FROM customers;

-- 2) Барлық көліктер
SELECT * FROM cars;

-- 3) Барлық филиалдар
SELECT * FROM branches;

-- 4) Барлық қызметкерлер
SELECT * FROM employees;

-- 5) Көлік брендтерінің тізімі
SELECT name FROM car_brands ORDER BY name;

-- 6) Көлік модельдерінің тізімі
SELECT model_id, name FROM car_models ORDER BY name;

-- 7) Санаттар мен тәуліктік бағалар
SELECT name, daily_rate FROM car_categories ORDER BY daily_rate;

-- 8) Клиенттердің аты мен телефоны
SELECT full_name, phone FROM customers;

-- 9) Көліктердің нөмірі мен түсі
SELECT plate_number, color FROM cars;

-- 10) Барлық төлемдер
SELECT * FROM payments;

-- ============================================================
-- B. WHERE — қарапайым сүзгілер
-- ============================================================

-- 11) Бос (available) көліктер
SELECT plate_number, year, color FROM cars WHERE status = 'available';

-- 12) Қазір жалдауда (rented) тұрған көліктер
SELECT plate_number, color FROM cars WHERE status = 'rented';

-- 13) 2023 жылдан кейін шыққан көліктер
SELECT plate_number, year FROM cars WHERE year >= 2023;

-- 14) Түсі қара (Black) көліктер
SELECT plate_number, year FROM cars WHERE color = 'Black';

-- 15) Жүрісі 30 000 км-ден аз көліктер
SELECT plate_number, mileage FROM cars WHERE mileage < 30000;

-- 16) Жүрісі 50 000 км-ден көп көліктер
SELECT plate_number, mileage FROM cars WHERE mileage > 50000;

-- 17) Алматы филиалының қызметкерлері (branch_id = 1)
SELECT full_name, position FROM employees WHERE branch_id = 1;

-- 18) Тек менеджерлер
SELECT full_name, phone FROM employees WHERE position = 'Менеджер';

-- 19) Тәуліктік бағасы 20 000 ₸-ден жоғары санаттар
SELECT name, daily_rate FROM car_categories WHERE daily_rate > 20000;

-- 20) Қысқа мерзімді (short) жалдаулар
SELECT rental_id, start_date, end_date, total_amount
FROM rentals WHERE rental_type = 'short';

-- 21) Ұзақ мерзімді (long) жалдаулар
SELECT rental_id, start_date, end_date, total_amount
FROM rentals WHERE rental_type = 'long';

-- 22) Жабылған (closed) жалдаулар
SELECT rental_id, customer_id, total_amount FROM rentals WHERE status = 'closed';

-- 23) Әлі қайтарылмаған жалдаулар (return_date бос)
SELECT rental_id, customer_id, car_id, end_date
FROM rentals WHERE return_date IS NULL;

-- 24) Картамен жасалған төлемдер
SELECT payment_id, rental_id, amount FROM payments WHERE method = 'card';

-- 25) 500 000 ₸-ден асатын төлемдер
SELECT payment_id, rental_id, amount FROM payments WHERE amount > 500000;

-- 26) Төленбеген айыппұлдар
SELECT fine_id, rental_id, amount, description FROM fines WHERE is_paid = FALSE;

-- 27) Төленген айыппұлдар
SELECT fine_id, rental_id, amount, description FROM fines WHERE is_paid = TRUE;

-- 28) 1995 жылдан кейін туған клиенттер
SELECT full_name, birth_date FROM customers WHERE birth_date > '1995-01-01';

-- 29) Аты "А" әрпінен басталатын клиенттер
SELECT full_name FROM customers WHERE full_name LIKE 'А%';

-- 30) Email-і mail.kz доменінде болатын клиенттер
SELECT full_name, email FROM customers WHERE email LIKE '%@mail.kz';

-- ============================================================
-- C. ORDER BY / LIMIT / DISTINCT / BETWEEN / IN
-- ============================================================

-- 31) Көліктерді шыққан жылы бойынша (жаңадан ескіге)
SELECT plate_number, year FROM cars ORDER BY year DESC;

-- 32) Көліктерді жүрісі бойынша өсу ретімен
SELECT plate_number, mileage FROM cars ORDER BY mileage ASC;

-- 33) Ең қымбат 3 төлем
SELECT payment_id, amount FROM payments ORDER BY amount DESC LIMIT 3;

-- 34) Ең арзан 2 санат
SELECT name, daily_rate FROM car_categories ORDER BY daily_rate LIMIT 2;

-- 35) Соңғы 3 жалдау (басталу күні бойынша)
SELECT rental_id, start_date, status FROM rentals ORDER BY start_date DESC LIMIT 3;

-- 36) Көліктердің бірегей түстері
SELECT DISTINCT color FROM cars;

-- 37) Төлем әдістерінің бірегей түрлері
SELECT DISTINCT method FROM payments;

-- 38) Жылы 2022-2024 аралығындағы көліктер
SELECT plate_number, year FROM cars WHERE year BETWEEN 2022 AND 2024;

-- 39) Сомасы 100 000 мен 600 000 аралығындағы төлемдер
SELECT payment_id, amount FROM payments WHERE amount BETWEEN 100000 AND 600000;

-- 40) Түсі қара немесе ақ көліктер
SELECT plate_number, color FROM cars WHERE color IN ('Black','White');

-- 41) Қара түсті ЖӘНЕ бос көліктер
SELECT plate_number, color, status FROM cars
WHERE color = 'Black' AND status = 'available';

-- 42) Клиенттерді әліпби ретімен
SELECT full_name FROM customers ORDER BY full_name;

-- ============================================================
-- D. Қарапайым агрегаттар (COUNT, SUM, AVG, MIN, MAX)
-- ============================================================

-- 43) Барлық көліктер саны
SELECT COUNT(*) AS cars_total FROM cars;

-- 44) Клиенттер саны
SELECT COUNT(*) AS customers_total FROM customers;

-- 45) Жалдаулар саны
SELECT COUNT(*) AS rentals_total FROM rentals;

-- 46) Түскен барлық төлемдер сомасы
SELECT SUM(amount) AS total_revenue FROM payments;

-- 47) Орташа төлем сомасы
SELECT ROUND(AVG(amount), 2) AS avg_payment FROM payments;

-- 48) Ең үлкен және ең кіші төлем
SELECT MAX(amount) AS max_payment, MIN(amount) AS min_payment FROM payments;

-- 49) Көліктердің орташа жүрісі
SELECT ROUND(AVG(mileage)) AS avg_mileage FROM cars;

-- 50) Ең жаңа және ең ескі көлік жылы
SELECT MAX(year) AS newest, MIN(year) AS oldest FROM cars;

-- 51) Жөндеуге жұмсалған жалпы сома
SELECT SUM(cost) AS total_repairs FROM repairs;

-- 52) ТҚ-ға жұмсалған жалпы сома
SELECT SUM(cost) AS total_maintenance FROM maintenance;

-- 53) Төленбеген айыппұлдардың жалпы сомасы
SELECT COALESCE(SUM(amount),0) AS unpaid_fines FROM fines WHERE is_paid = FALSE;

-- 54) Сақтандыруға кеткен жалпы шығын
SELECT SUM(cost) AS total_insurance FROM insurance;

-- 55) Қазір бос көліктер саны
SELECT COUNT(*) AS available_cars FROM cars WHERE status = 'available';

-- ============================================================
-- E. GROUP BY — топтау
-- ============================================================

-- 56) Көліктер саны статус бойынша
SELECT status, COUNT(*) AS cnt FROM cars GROUP BY status;

-- 57) Көліктер саны түс бойынша
SELECT color, COUNT(*) AS cnt FROM cars GROUP BY color;

-- 58) Көліктер саны филиал бойынша
SELECT branch_id, COUNT(*) AS cars_cnt FROM cars GROUP BY branch_id;

-- 59) Қызметкерлер саны филиал бойынша
SELECT branch_id, COUNT(*) AS employees_cnt FROM employees GROUP BY branch_id;

-- 60) Жалдаулар саны түрі бойынша (short / long)
SELECT rental_type, COUNT(*) AS cnt FROM rentals GROUP BY rental_type;

-- 61) Жалдаулар саны статус бойынша
SELECT status, COUNT(*) AS cnt FROM rentals GROUP BY status;

-- 62) Төлем сомасы әдіс бойынша
SELECT method, SUM(amount) AS total FROM payments GROUP BY method;

-- 63) Төлемдер саны әдіс бойынша
SELECT method, COUNT(*) AS cnt FROM payments GROUP BY method;

-- 64) Әр клиенттің жалдау саны (customer_id бойынша)
SELECT customer_id, COUNT(*) AS rentals_cnt FROM rentals GROUP BY customer_id;

-- 65) Әр көліктің жалдау саны (car_id бойынша)
SELECT car_id, COUNT(*) AS rentals_cnt FROM rentals GROUP BY car_id;

-- 66) Әр көліктің жөндеу шығыны
SELECT car_id, SUM(cost) AS repairs_cost FROM repairs GROUP BY car_id;

-- 67) Әр көліктің ТҚ шығыны
SELECT car_id, SUM(cost) AS maintenance_cost FROM maintenance GROUP BY car_id;

-- 68) Сақтандыру компаниялары бойынша полис саны
SELECT company, COUNT(*) AS policies FROM insurance GROUP BY company;

-- 69) Бірнеше рет жалдаған клиенттер (HAVING)
SELECT customer_id, COUNT(*) AS rentals_cnt
FROM rentals GROUP BY customer_id HAVING COUNT(*) > 1;

-- 70) Бірнеше рет жалдалған көліктер (HAVING)
SELECT car_id, COUNT(*) AS rentals_cnt
FROM rentals GROUP BY car_id HAVING COUNT(*) > 1;

-- ============================================================
-- F. Қарапайым JOIN (2 кесте)
-- ============================================================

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

-- ============================================================
-- G. 3 кестелік JOIN және толық атаулар
-- ============================================================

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

-- ============================================================
-- H. LEFT JOIN, подзапрос, қарапайым есептеулер
-- ============================================================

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

-- ============================================================
-- I. Функцияларды тексеру (деректерді өзгертеді — қаласаңыз ғана қосыңыз)
-- ============================================================
-- SELECT book_car(3, 2, 1, '2026-12-10', '2026-12-15', 'short');
-- SELECT return_car(6);
-- SELECT log_maintenance(2, 'Май ауыстыру', 62000, 30000);
