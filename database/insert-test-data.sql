
INSERT INTO customers (first_name, last_name, email, registration_date)
VALUES
    ('Иван', 'Иванов', 'ivan@example.com', '2025-01-10'),
    ('Петр', 'Петров', 'petr@example.com', '2025-02-15'),
    ('Анна', 'Сидорова', 'anna@example.com', '2025-03-20'),
    ('Мария', 'Кузнецова', 'maria@example.com', '2025-04-05'),
    ('Алексей', 'Смирнов', 'alex@example.com', '2025-05-12');

INSERT INTO products (product_name, price, stock_quantity)
VALUES
    ('Ноутбук', 75000.00, 10),
    ('Смартфон', 45000.00, 25),
    ('Наушники', 5000.00, 50),
    ('Монитор', 22000.00, 15),
    ('Клавиатура', 3500.00, 0);

INSERT INTO orders (customer_id, product_id, quantity, order_date, status)
VALUES
    (1, 1, 1, '2025-06-01', 'completed'),
    (2, 2, 2, '2025-06-02', 'completed'),
    (3, 3, 1, '2025-06-03', 'pending'),
    (1, 4, 1, '2025-06-04', 'completed'),
    (4, 5, 2, '2025-06-05', 'cancelled'),
    (5, 2, 1, '2025-06-06', 'pending'),
    (2, 3, 3, '2025-06-07', 'completed'),
    (3, 1, 1, '2025-06-08', 'pending');
