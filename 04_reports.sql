-- АНАЛИТИКАЛЫҚ ЕСЕПТЕР

-- 1) Автопарктің бос тұру уақыты (2026 жыл, күнмен)
WITH rented AS (
    SELECT car_id,
           SUM(LEAST(COALESCE(return_date,end_date), DATE '2026-12-01')
               - GREATEST(start_date, DATE '2026-01-01')) AS rented_days
    FROM rentals
    WHERE status <> 'cancelled'
    GROUP BY car_id
)
SELECT c.plate_number,
       b.name || ' ' || m.name AS car,
       COALESCE(r.rented_days,0) AS rented_days,
       (DATE '2026-12-01' - DATE '2026-01-01') - COALESCE(r.rented_days,0) AS idle_days
FROM cars c
JOIN car_models m ON m.model_id = c.model_id
JOIN car_brands b ON b.brand_id = m.brand_id
LEFT JOIN rented r ON r.car_id = c.car_id
ORDER BY idle_days DESC;

-- 2) Ең табысты модельдер (түскен төлем – жөндеу – ТҚ)
SELECT b.name || ' ' || m.name AS model,
       COALESCE(SUM(p.amount),0)                       AS revenue,
       COALESCE(rep.cost,0) + COALESCE(mt.cost,0)      AS expenses,
       COALESCE(SUM(p.amount),0) - COALESCE(rep.cost,0) - COALESCE(mt.cost,0) AS profit
FROM car_models m
JOIN car_brands b ON b.brand_id = m.brand_id
LEFT JOIN cars c ON c.model_id = m.model_id
LEFT JOIN rentals r ON r.car_id = c.car_id
LEFT JOIN payments p ON p.rental_id = r.rental_id
LEFT JOIN (SELECT c2.model_id, SUM(x.cost) cost FROM repairs x
           JOIN cars c2 USING (car_id) GROUP BY c2.model_id) rep ON rep.model_id = m.model_id
LEFT JOIN (SELECT c3.model_id, SUM(x.cost) cost FROM maintenance x
           JOIN cars c3 USING (car_id) GROUP BY c3.model_id) mt ON mt.model_id = m.model_id
GROUP BY b.name, m.name, rep.cost, mt.cost
ORDER BY profit DESC;

-- 3) Жөндеу мен ТҚ-ға кететін шығындар (көлік бойынша)
SELECT c.plate_number,
       b.name || ' ' || m.name AS car,
       COALESCE((SELECT SUM(cost) FROM repairs     WHERE car_id = c.car_id),0) AS repairs_cost,
       COALESCE((SELECT SUM(cost) FROM maintenance WHERE car_id = c.car_id),0) AS maintenance_cost,
       COALESCE((SELECT SUM(cost) FROM repairs     WHERE car_id = c.car_id),0)
     + COALESCE((SELECT SUM(cost) FROM maintenance WHERE car_id = c.car_id),0) AS total_cost
FROM cars c
JOIN car_models m ON m.model_id = c.model_id
JOIN car_brands b ON b.brand_id = m.brand_id
ORDER BY total_cost DESC;

-- Қосымша: қайтару кезіндегі төленбеген айыппұлдар
SELECT r.rental_id, cu.full_name, SUM(f.amount) AS unpaid_fines
FROM fines f
JOIN rentals r ON r.rental_id = f.rental_id
JOIN customers cu ON cu.customer_id = r.customer_id
WHERE f.is_paid = FALSE
GROUP BY r.rental_id, cu.full_name;
