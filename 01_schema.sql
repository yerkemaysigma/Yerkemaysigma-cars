-- CASE 09: CAR RENTAL MANAGEMENT SYSTEM (PostgreSQL)
-- Бұрын бар болса, тазалап қайта құру
DROP TABLE IF EXISTS fines, repairs, maintenance, insurance, payments,
    rental_details, rentals, cars, customers, employees, branches,
    car_models, car_categories, car_brands CASCADE;

CREATE TABLE car_brands (
    brand_id    SERIAL PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE car_models (
    model_id    SERIAL PRIMARY KEY,
    brand_id    INT NOT NULL REFERENCES car_brands(brand_id),
    name        VARCHAR(50) NOT NULL,
    UNIQUE (brand_id, name)
);

CREATE TABLE car_categories (
    category_id SERIAL PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE,
    daily_rate  NUMERIC(10,2) NOT NULL CHECK (daily_rate > 0)
);

CREATE TABLE branches (
    branch_id   SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    city        VARCHAR(50) NOT NULL,
    address     VARCHAR(200),
    phone       VARCHAR(20)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    branch_id   INT NOT NULL REFERENCES branches(branch_id),
    full_name   VARCHAR(100) NOT NULL,
    position    VARCHAR(50),
    phone       VARCHAR(20),
    hire_date   DATE DEFAULT CURRENT_DATE
);

CREATE TABLE customers (
    customer_id    SERIAL PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    phone          VARCHAR(20),
    email          VARCHAR(100),
    driver_license VARCHAR(30) NOT NULL UNIQUE,
    birth_date     DATE
);

CREATE TABLE cars (
    car_id       SERIAL PRIMARY KEY,
    model_id     INT NOT NULL REFERENCES car_models(model_id),
    category_id  INT NOT NULL REFERENCES car_categories(category_id),
    branch_id    INT NOT NULL REFERENCES branches(branch_id),
    plate_number VARCHAR(15) NOT NULL UNIQUE,
    year         INT CHECK (year >= 1990),
    color        VARCHAR(30),
    mileage      INT DEFAULT 0,
    status       VARCHAR(15) NOT NULL DEFAULT 'available'
                 CHECK (status IN ('available','rented','repair'))
);

CREATE TABLE rentals (
    rental_id    SERIAL PRIMARY KEY,
    customer_id  INT NOT NULL REFERENCES customers(customer_id),
    car_id       INT NOT NULL REFERENCES cars(car_id),
    employee_id  INT NOT NULL REFERENCES employees(employee_id),
    start_date   DATE NOT NULL,
    end_date     DATE NOT NULL,
    return_date  DATE,
    rental_type  VARCHAR(10) NOT NULL CHECK (rental_type IN ('short','long')),
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    status       VARCHAR(10) NOT NULL DEFAULT 'booked'
                 CHECK (status IN ('booked','active','closed','cancelled')),
    CHECK (end_date > start_date)
);

CREATE TABLE rental_details (
    detail_id        SERIAL PRIMARY KEY,
    rental_id        INT NOT NULL REFERENCES rentals(rental_id) ON DELETE CASCADE,
    daily_rate       NUMERIC(10,2) NOT NULL,
    days             INT NOT NULL,
    discount_percent NUMERIC(5,2) DEFAULT 0,
    extra_fee        NUMERIC(10,2) DEFAULT 0
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    rental_id  INT NOT NULL REFERENCES rentals(rental_id),
    amount     NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    method     VARCHAR(20) CHECK (method IN ('cash','card','transfer')),
    paid_at    DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE insurance (
    insurance_id  SERIAL PRIMARY KEY,
    car_id        INT NOT NULL REFERENCES cars(car_id),
    company       VARCHAR(100) NOT NULL,
    policy_number VARCHAR(50) NOT NULL UNIQUE,
    start_date    DATE NOT NULL,
    end_date      DATE NOT NULL,
    cost          NUMERIC(10,2),
    CHECK (end_date > start_date)
);

CREATE TABLE maintenance (
    maintenance_id SERIAL PRIMARY KEY,
    car_id         INT NOT NULL REFERENCES cars(car_id),
    service_date   DATE NOT NULL,
    service_type   VARCHAR(100),
    mileage        INT,
    cost           NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE repairs (
    repair_id   SERIAL PRIMARY KEY,
    car_id      INT NOT NULL REFERENCES cars(car_id),
    rental_id   INT REFERENCES rentals(rental_id),
    start_date  DATE NOT NULL,
    end_date    DATE,
    description VARCHAR(200),
    cost        NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE fines (
    fine_id     SERIAL PRIMARY KEY,
    rental_id   INT NOT NULL REFERENCES rentals(rental_id),
    car_id      INT NOT NULL REFERENCES cars(car_id),
    fine_date   DATE NOT NULL,
    amount      NUMERIC(10,2) NOT NULL,
    description VARCHAR(200),
    is_paid     BOOLEAN NOT NULL DEFAULT FALSE
);
