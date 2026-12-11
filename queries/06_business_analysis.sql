-- CASE 09: аналитикалық есептер

-- 1) Автопарктің бос тұру уақыты (2026 жыл, 01.01–01.12 аралығы)
WITH rented AS (
    SELECT car_id,
           SUM(LEAST(COALESCE(return_date,end_date), DATE '2026-12-01')
               - GREATEST(start_date, DATE '2026-01-01')) AS rented_days
    FROM rentals
    WHERE status <> 'cancelled'
      AND start_date < DATE '2026-12-01'
      AND COALESCE(return_date,end_date) > DATE '2026-01-01'
    GROUP BY car_id
)
SELECT c.plate_number, b.name || ' ' || m.name AS car,
       COALESCE(r.rented_days,0) AS rented_days,
       (DATE '2026-12-01' - DATE '2026-01-01') - COALESCE(r.rented_days,0) AS idle_days
FROM cars c
JOIN car_models m ON m.model_id = c.model_id
JOIN car_brands b ON b.brand_id = m.brand_id
LEFT JOIN rented r ON r.car_id = c.car_id
ORDER BY idle_days DESC;

-- 2) Ең табысты модельдер (түскен төлем – жөндеу – ТҚ)
-- Ескерту: агрегаттарды бөлек есептеу төлемдердің JOIN кезінде қайталануын болдырмайды.
WITH revenue AS (
    SELECT c.model_id, SUM(p.amount) AS revenue
    FROM cars c
    JOIN rentals r ON r.car_id = c.car_id
    JOIN payments p ON p.rental_id = r.rental_id
    GROUP BY c.model_id
),
repair_cost AS (
    SELECT c.model_id, SUM(x.cost) AS expenses
    FROM repairs x JOIN cars c ON c.car_id = x.car_id
    GROUP BY c.model_id
),
maintenance_cost AS (
    SELECT c.model_id, SUM(x.cost) AS expenses
    FROM maintenance x JOIN cars c ON c.car_id = x.car_id
    GROUP BY c.model_id
)
SELECT b.name || ' ' || m.name AS model,
       COALESCE(rv.revenue,0) AS revenue,
       COALESCE(rc.expenses,0) + COALESCE(mc.expenses,0) AS expenses,
       COALESCE(rv.revenue,0) - COALESCE(rc.expenses,0) - COALESCE(mc.expenses,0) AS profit
FROM car_models m
JOIN car_brands b ON b.brand_id = m.brand_id
LEFT JOIN revenue rv ON rv.model_id = m.model_id
LEFT JOIN repair_cost rc ON rc.model_id = m.model_id
LEFT JOIN maintenance_cost mc ON mc.model_id = m.model_id
ORDER BY profit DESC;

-- 3) Жөндеу мен ТҚ шығындары (көлік бойынша)
SELECT c.plate_number, b.name || ' ' || m.name AS car,
       COALESCE((SELECT SUM(cost) FROM repairs WHERE car_id=c.car_id),0) AS repairs_cost,
       COALESCE((SELECT SUM(cost) FROM maintenance WHERE car_id=c.car_id),0) AS maintenance_cost,
       COALESCE((SELECT SUM(cost) FROM repairs WHERE car_id=c.car_id),0)
       + COALESCE((SELECT SUM(cost) FROM maintenance WHERE car_id=c.car_id),0) AS total_cost
FROM cars c
JOIN car_models m ON m.model_id=c.model_id
JOIN car_brands b ON b.brand_id=m.brand_id
ORDER BY total_cost DESC;

-- 4) Қосымша: қайтару кезіндегі төленбеген айыппұлдар
SELECT r.rental_id, cu.full_name, SUM(f.amount) AS unpaid_fines
FROM fines f
JOIN rentals r ON r.rental_id=f.rental_id
JOIN customers cu ON cu.customer_id=r.customer_id
WHERE f.is_paid=FALSE
GROUP BY r.rental_id, cu.full_name;
