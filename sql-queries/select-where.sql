
-- 1. Получение всех клиентов
SELECT *
FROM customers;

-- 2. Фильтрация по имени
SELECT *
FROM customers
WHERE first_name = 'Иван';

-- 3. Товары дороже 10000
SELECT *
FROM products
WHERE price > 10000
ORDER BY price DESC;

-- 4. Заказы по нескольким условиям
SELECT *
FROM orders
WHERE status = 'completed'
  AND quantity > 1;

-- 5. Фильтрация по диапазону цен
SELECT *
FROM products
WHERE price BETWEEN 5000 AND 45000;

-- 6. Проверка NULL
SELECT *
FROM customers
WHERE email IS NULL;
