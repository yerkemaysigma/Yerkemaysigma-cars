-- CASE 09: тест деректері
INSERT INTO car_brands(name) VALUES ('Toyota'),('Hyundai'),('BMW');

INSERT INTO car_models(brand_id,name) VALUES
(1,'Camry'),(1,'Corolla'),(2,'Elantra'),(2,'Tucson'),(3,'X5');

INSERT INTO car_categories(name,daily_rate) VALUES
('Economy',18000),('Comfort',30000),('Premium',60000);

INSERT INTO branches(name,city,address,phone) VALUES
('Алматы филиалы','Almaty','Абай даңғ. 10','+77001112233'),
('Астана филиалы','Astana','Тәуелсіздік 5','+77004445566');

INSERT INTO employees(branch_id,full_name,position,phone,hire_date) VALUES
(1,'Асқар Нұрланов','Менеджер','+77011111111','2024-02-01'),
(2,'Дана Серікова','Менеджер','+77022222222','2024-05-15'),
(1,'Ержан Беков','Кассир','+77033333333','2025-01-10');

INSERT INTO customers(full_name,phone,email,driver_license,birth_date) VALUES
('Айбек Омаров','+77051110000','aibek@mail.kz','KZ100001','1995-03-12'),
('Мадина Қасымова','+77052220000','madina@mail.kz','KZ100002','1992-07-25'),
('Руслан Ахметов','+77053330000','ruslan@mail.kz','KZ100003','1988-11-02'),
('Гүлнар Сейітова','+77054440000','gulnar@mail.kz','KZ100004','1998-01-30');

INSERT INTO cars(model_id,category_id,branch_id,plate_number,year,color,mileage,status) VALUES
(1,2,1,'777AAA02',2022,'Black',45000,'rented'),
(2,1,1,'111BBB02',2021,'White',60000,'available'),
(3,1,2,'222CCC01',2023,'Silver',20000,'available'),
(4,2,2,'333DDD01',2023,'Blue',25000,'available'),
(5,3,1,'999EEE02',2024,'Black',12000,'available');

INSERT INTO insurance(car_id,company,policy_number,start_date,end_date,cost) VALUES
(1,'Nomad Insurance','POL-001','2025-12-01','2027-12-01',250000),
(2,'Nomad Insurance','POL-002','2025-12-01','2027-12-01',200000),
(3,'Eurasia','POL-003','2025-12-01','2027-12-01',210000),
(4,'Eurasia','POL-004','2025-12-01','2027-12-01',260000),
(5,'Nomad Insurance','POL-005','2025-12-01','2027-12-01',450000);

INSERT INTO rentals(customer_id,car_id,employee_id,start_date,end_date,return_date,rental_type,total_amount,status) VALUES
(1,1,1,'2026-01-10','2026-01-15','2026-01-15','short',150000,'closed'),
(2,2,1,'2026-02-01','2026-03-01','2026-03-01','long',504000,'closed'),
(3,3,2,'2026-03-05','2026-03-08','2026-03-09','short',60000,'closed'),
(1,5,1,'2026-05-01','2026-05-10','2026-05-10','short',540000,'closed'),
(4,4,2,'2026-06-01','2026-08-01','2026-08-01','long',2135000,'closed'),
(2,1,3,'2026-11-25','2026-12-05',NULL,'short',300000,'active');

INSERT INTO rental_details(rental_id,daily_rate,days,discount_percent,extra_fee) VALUES
(1,30000,5,0,0),(2,18000,28,0,0),(3,20000,3,0,0),
(4,60000,9,0,0),(5,35000,61,0,0),(6,30000,10,0,0);

INSERT INTO payments(rental_id,amount,method,paid_at) VALUES
(1,150000,'card','2026-01-10'),
(2,504000,'transfer','2026-02-01'),
(3,60000,'cash','2026-03-05'),
(4,540000,'card','2026-05-01'),
(5,2135000,'transfer','2026-06-01'),
(6,100000,'card','2026-11-25');

INSERT INTO maintenance(car_id,service_date,service_type,mileage,cost) VALUES
(1,'2026-04-01','Май ауыстыру',40000,25000),
(2,'2026-04-10','Тежегіш қаптамасы',55000,40000),
(4,'2026-09-01','Жоспарлы ТҚ',23000,35000),
(5,'2026-07-01','Жоспарлы ТҚ',10000,50000);

INSERT INTO repairs(car_id,rental_id,start_date,end_date,description,cost) VALUES
(2,2,'2026-03-02','2026-03-06','Бампер жөндеу',120000),
(5,4,'2026-05-11','2026-05-15','Есік сызаты',90000),
(3,3,'2026-03-10','2026-03-12','Шыны ауыстыру',70000);

INSERT INTO fines(rental_id,car_id,fine_date,amount,description,is_paid) VALUES
(4,5,'2026-05-05',15000,'Жылдамдықты асыру',FALSE),
(3,3,'2026-03-06',10000,'Тұраққа тыйым',TRUE);
