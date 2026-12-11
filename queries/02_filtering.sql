-- CASE 09: SELECT тапсырмалары 11–42
-- Барлық сұраулар тек SELECT; деректерді өзгертпейді.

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
