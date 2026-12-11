-- CASE 09: бизнес функциялар

-- 1) Көлік брондау + сақтандыру полисін тексеру
CREATE OR REPLACE FUNCTION book_car(
    p_customer INT, p_car INT, p_employee INT,
    p_start DATE, p_end DATE, p_type VARCHAR
) RETURNS INT AS $$
DECLARE
    v_rate NUMERIC;
    v_days INT := p_end - p_start;
    v_id INT;
BEGIN
    IF p_end <= p_start THEN
        RAISE EXCEPTION 'Аяқталу күні басталу күнінен кейін болуы керек';
    END IF;

    IF p_type NOT IN ('short','long') THEN
        RAISE EXCEPTION 'Жалдау түрі short немесе long болуы керек';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM insurance
        WHERE car_id = p_car AND start_date <= p_start AND end_date >= p_end
    ) THEN
        RAISE EXCEPTION 'Көліктің сақтандыру полисі жарамсыз (car_id=%)', p_car;
    END IF;

    IF EXISTS (SELECT 1 FROM cars WHERE car_id = p_car AND status = 'repair') THEN
        RAISE EXCEPTION 'Көлік жөндеуде';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM cars WHERE car_id = p_car) THEN
        RAISE EXCEPTION 'Көлік табылмады';
    END IF;

    IF EXISTS (
        SELECT 1 FROM rentals
        WHERE car_id = p_car AND status IN ('booked','active')
          AND start_date < p_end AND end_date > p_start
    ) THEN
        RAISE EXCEPTION 'Бұл күндерде көлік бос емес';
    END IF;

    SELECT cc.daily_rate INTO v_rate
    FROM cars c JOIN car_categories cc USING (category_id)
    WHERE c.car_id = p_car;

    INSERT INTO rentals(customer_id,car_id,employee_id,start_date,end_date,
                        rental_type,total_amount,status)
    VALUES (p_customer,p_car,p_employee,p_start,p_end,p_type,v_rate*v_days,'booked')
    RETURNING rental_id INTO v_id;

    INSERT INTO rental_details(rental_id,daily_rate,days)
    VALUES (v_id,v_rate,v_days);

    RETURN v_id;
END;
$$ LANGUAGE plpgsql;

-- 2) Қайтару кезінде айыппұлдарды тексеру
CREATE OR REPLACE FUNCTION return_car(p_rental INT)
RETURNS NUMERIC AS $$
DECLARE
    v_unpaid NUMERIC;
    v_car INT;
BEGIN
    SELECT COALESCE(SUM(amount),0) INTO v_unpaid
    FROM fines WHERE rental_id = p_rental AND is_paid = FALSE;

    IF v_unpaid > 0 THEN
        RAISE NOTICE 'Төленбеген айыппұлдар: % ₸', v_unpaid;
    END IF;

    UPDATE rentals SET return_date = CURRENT_DATE, status = 'closed'
    WHERE rental_id = p_rental
    RETURNING car_id INTO v_car;

    IF v_car IS NULL THEN
        RAISE EXCEPTION 'Жалдау жазбасы табылмады: %', p_rental;
    END IF;

    UPDATE cars SET status = 'available' WHERE car_id = v_car;
    RETURN v_unpaid;
END;
$$ LANGUAGE plpgsql;

-- 3) Техникалық қызметті есепке алу
CREATE OR REPLACE FUNCTION log_maintenance(
    p_car INT, p_type VARCHAR, p_mileage INT, p_cost NUMERIC
) RETURNS VOID AS $$
BEGIN
    INSERT INTO maintenance(car_id,service_date,service_type,mileage,cost)
    VALUES (p_car,CURRENT_DATE,p_type,p_mileage,p_cost);
    UPDATE cars SET mileage = p_mileage WHERE car_id = p_car;
END;
$$ LANGUAGE plpgsql;

-- Тексеру мысалдары (қажет болса ғана орындаңыз: деректер өзгереді)
-- SELECT book_car(3,2,1,'2026-12-10','2026-12-15','short');
-- SELECT return_car(6);
-- SELECT log_maintenance(2,'Май ауыстыру',62000,30000);
