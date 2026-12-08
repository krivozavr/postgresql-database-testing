
-- 1. Проверка ROLLBACK
BEGIN;

INSERT INTO customers
    (first_name, last_name, email, registration_date)
VALUES
    ('Тестовый', 'Пользователь', 'rollback@example.com', CURRENT_DATE);

SELECT *
FROM customers
WHERE email = 'rollback@example.com';

ROLLBACK;

-- 2. Проверка COMMIT
BEGIN;

INSERT INTO customers
    (first_name, last_name, email, registration_date)
VALUES
    ('Тестовый', 'Пользователь', 'commit@example.com', CURRENT_DATE);

COMMIT;

-- 3. Проверка сохраненной записи
SELECT *
FROM customers
WHERE email = 'commit@example.com';

-- 4. Удаление тестовой записи
DELETE FROM customers
WHERE email = 'commit@example.com';

-- 5. Проверка UPDATE и ROLLBACK
BEGIN;

UPDATE orders
SET status = 'completed'
WHERE order_id = 3;

SELECT order_id, status
FROM orders
WHERE order_id = 3;

ROLLBACK;

-- 6. Проверка запрета удаления связанного клиента
DELETE FROM customers
WHERE customer_id = 1;
