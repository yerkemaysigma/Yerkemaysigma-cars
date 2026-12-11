-- CASE 09: SELECT тапсырмалары 43–70
-- Барлық сұраулар тек SELECT; деректерді өзгертпейді.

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
