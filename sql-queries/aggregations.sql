
-- 1. Агрегатные функции
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_items,
    AVG(quantity) AS average_quantity,
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity
FROM orders;

-- 2. Количество заказов по статусам
SELECT
    status,
    COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY orders_count DESC;

-- 3. Количество товаров по клиентам
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(o.quantity) AS total_items
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_items DESC;

-- 4. Клиенты с несколькими заказами
SELECT
    customer_id,
    COUNT(*) AS orders_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
