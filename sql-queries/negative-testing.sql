
-- 1. NOT NULL: попытка добавить клиента без имени
INSERT INTO customers
    (first_name, last_name, email, registration_date)
VALUES
    (NULL, 'Тестовый', 'test@example.com', CURRENT_DATE);

-- 2. UNIQUE: дублирование email
INSERT INTO customers
    (first_name, last_name, email, registration_date)
VALUES
    ('Тест', 'Дубликатов', 'ivan@example.com', CURRENT_DATE);

-- 3. CHECK: отрицательная цена
INSERT INTO products
    (product_name, price, stock_quantity)
VALUES
    ('Некорректный товар', -100, 10);

-- 4. CHECK: отрицательный остаток
INSERT INTO products
    (product_name, price, stock_quantity)
VALUES
    ('Товар с отрицательным остатком', 1000, -5);

-- 5. FOREIGN KEY: несуществующий клиент
INSERT INTO orders
    (customer_id, product_id, quantity, order_date, status)
VALUES
    (9999, 1, 1, CURRENT_DATE, 'pending');

-- 6. CHECK: нулевое количество
INSERT INTO orders
    (customer_id, product_id, quantity, order_date, status)
VALUES
    (1, 1, 0, CURRENT_DATE, 'pending');

-- 7. FOREIGN KEY: несуществующий товар
INSERT INTO orders
    (customer_id, product_id, quantity, order_date, status)
VALUES
    (1, 9999, 1, CURRENT_DATE, 'pending');

-- 8. CHECK: недопустимый статус
INSERT INTO orders
    (customer_id, product_id, quantity, order_date, status)
VALUES
    (1, 1, 1, CURRENT_DATE, 'unknown_status');
