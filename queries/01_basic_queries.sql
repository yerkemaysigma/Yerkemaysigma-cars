-- CASE 09: SELECT тапсырмалары 1–10
-- Барлық сұраулар тек SELECT; деректерді өзгертпейді.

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
