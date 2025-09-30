INSERT INTO customers (first_name, last_name, email, city, country) VALUES
('Chinedu', 'Okeke', 'chinedu.okeke@example.com', 'Lagos', 'Nigeria'),
('Aisha', 'Abdullahi', 'aisha.abdullahi@example.com', 'Abuja', 'Nigeria'),
('Emeka', 'Eze', 'emeka.eze@example.com', 'Enugu', 'Nigeria'),
('Ngozi', 'Ifeanyi', 'ngozi.ifeanyi@example.com', 'Port Harcourt', 'Nigeria'),
('Tunde', 'Adebayo', 'tunde.adebayo@example.com', 'Ibadan', 'Nigeria'),
('Zainab', 'Mohammed', 'zainab.mohammed@example.com', 'Kano', 'Nigeria');

-- Order 1 (Chinedu) - January 5
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 3500.00);
INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES
(1, 1, 2, 3000.00),   -- 2 Yam Tubers
(1, 4, 1, 2500.00);   -- 1 Plantain Bunch

UPDATE orders SET total_amount = (
    SELECT SUM(subtotal) FROM order_items WHERE order_id = 1
) WHERE order_id = 1;


-- Order 2 (Aisha) - February 15
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(2, '2025-02-15', 0.00);
INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES
(2, 6, 1, 28000.00),  -- 1 Bag Rice
(2, 9, 1, 16000.00);  -- 1 Groundnut Oil

UPDATE orders SET total_amount = (
    SELECT SUM(subtotal) FROM order_items WHERE order_id = 2
) WHERE order_id = 2;


-- Order 3 (Emeka) - March 10
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(3, '2025-03-10', 0.00);
INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES
(3, 2, 3, 3600.00),  -- 3 Bags Cassava
(3, 3, 1, 18000.00); -- Palm Oil

UPDATE orders SET total_amount = (
    SELECT SUM(subtotal) FROM order_items WHERE order_id = 3
) WHERE order_id = 3;


-- Order 4 (Ngozi) - April 22
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(4, '2025-04-22', 0.00);
INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES
(4, 7, 1, 5500.00),  -- Pepper Basket
(4, 8, 1, 6000.00);  -- Tomatoes Basket

UPDATE orders SET total_amount = (
    SELECT SUM(subtotal) FROM order_items WHERE order_id = 4
) WHERE order_id = 4;


-- Order 5 (Zainab) - May 30
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(5, '2025-05-30', 0.00);
INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES
(5, 10, 5, 22500.00); -- 5 Chickens

UPDATE orders SET total_amount = (
    SELECT SUM(subtotal) FROM order_items WHERE order_id = 5
) WHERE order_id = 5;


SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
