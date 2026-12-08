
-- 1. Заказы и клиенты
SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- 2. Объединение трех таблиц
SELECT
    o.order_id,
    c.first_name,
    p.product_name,
    o.quantity,
    p.price,
    o.quantity * p.price AS total_price,
    o.status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id;

-- 3. Поиск клиентов без заказов
SELECT
    c.customer_id,
    c.first_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 4. Проверка ссылочной целостности клиентов
SELECT o.order_id, o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 5. Проверка ссылочной целостности товаров
SELECT o.order_id, o.product_id
FROM orders o
LEFT JOIN products p
    ON o.product_id = p.product_id
WHERE p.product_id IS NULL;
