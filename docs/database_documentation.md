# Дерекқор құжаттамасы

## Кестелер (14)

| Кесте | Мақсаты | Негізгі байланыстар |
|---|---|---|
| car_brands | Көлік брендтері | 1:N car_models |
| car_models | Бренд модельдері | N:1 car_brands; 1:N cars |
| car_categories | Санат және тәуліктік тариф | 1:N cars |
| branches | Филиалдар | 1:N employees, cars |
| employees | Қызметкерлер | N:1 branches; 1:N rentals |
| customers | Клиенттер | 1:N rentals |
| cars | Автокөліктер | N:1 model/category/branch; 1:N rentals, insurance, maintenance, repairs |
| rentals | Жалдау жазбалары | N:1 customer/car/employee; 1:N rental_details, payments, fines |
| rental_details | Жалдаудың тариф/күн/жеңілдік деректері | N:1 rentals |
| payments | Төлемдер | N:1 rentals |
| insurance | Сақтандыру полистері | N:1 cars |
| maintenance | Техникалық қызмет | N:1 cars |
| repairs | Жөндеу жұмыстары | N:1 cars; optional N:1 rentals |
| fines | Айыппұлдар | N:1 rentals және cars |

## Негізгі шектеулер
- Әр кестеде `SERIAL PRIMARY KEY`.
- Сыртқы кілттер арқылы кестелердің тұтастығы сақталады.
- Бренд атауы, санат атауы, жүргізуші куәлігі, көлік нөмірі және полис нөмірі бірегей.
- Санаттың тәуліктік тарифі және төлем сомасы оң болуы керек.
- Көлік статусы: `available`, `rented`, `repair`.
- Жалдау статусы: `booked`, `active`, `closed`, `cancelled`.
- Жалдау/сақтандыру күндерінің аяқталуы басталуынан кейін болуы керек.

## Функциялар
1. `book_car(...)` — күндерді, жалдау түрін, сақтандыруды, көлік статусын және брондаулардың қабаттасуын тексеріп, брондау мен detail жасайды.
2. `return_car(p_rental)` — төленбеген айыппұл сомасын шығарып, жалдауды жабады және көлікті қолжетімді етеді.
3. `log_maintenance(...)` — ТҚ жазбасын қосып, көлік жүрісін жаңартады.

## Іске қосу реті
`01_create_tables.sql` → `03_constraints.sql` → `02_insert_data.sql` → `04_functions.sql`.
Содан кейін `queries/` және `04_reports.sql` есептерін орындауға болады.
