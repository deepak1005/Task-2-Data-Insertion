USE ecommerce_db;

-- INSERT data into Users (with some NULLs)
INSERT INTO Users (name, email, password, phone_number, address) VALUES
('Ravi Kumar', 'ravi@example.com', 'pass123', '9876543210', 'Hyderabad'),
('Anjali Singh', 'anjali@example.com', 'secret456', NULL, 'Delhi'), -- phone_number is NULL
('Kiran Das', 'kiran@example.com', 'qwerty789', '9123456789', NULL); -- address is NULL

select * from Users;

-- INSERT data into Categories
INSERT INTO Categories (category_name) VALUES
('Electronics'),
('Books'),
('Clothing');

select * from Categories;


-- INSERT data into Products
INSERT INTO Products (product_name, description, price, stock, category_id) VALUES
('Smartphone', 'Latest model with 5G', 25000.00, 50, 1),
('Novel - Fiction', 'Bestseller of the year', 499.99, 100, 2),
('T-shirt', 'Cotton T-shirt', 299.00, 200, 3);

-- INSERT data into Orders
INSERT INTO Orders (user_id, order_date, total_amount, status) VALUES
(1, '2025-08-01', 25499.99, 'Processing'),
(2, '2025-08-02', 499.99, 'Shipped');


-- INSERT data into Order_Items
INSERT INTO Order_Items (order_id, product_id, quantity, price_at_time) VALUES
(1, 1, 1, 25000.00),
(1, 2, 1, 499.99),
(2, 2, 1, 499.99);

-- INSERT data into Payments (with NULL for one payment_method)
INSERT INTO Payments (order_id, payment_date, amount_paid, payment_method) VALUES
(1, '2025-08-01', 25499.99, 'Credit Card'),
(2, '2025-08-03', 499.99, NULL); -- Missing payment method


-- UPDATE statements to fix NULLs
UPDATE Users
SET phone_number = '9999999999'
WHERE name = 'Anjali Singh';


UPDATE Users
SET address = 'Mumbai'
WHERE name = 'Kiran Das';

SET SQL_SAFE_UPDATES = 0;

UPDATE Payments
SET payment_method = 'UPI'
WHERE order_id = 2;

-- DELETE a record (optional)
DELETE FROM Order_Items
WHERE order_item_id = 3; -- remove one item


DELETE FROM Users
WHERE user_id = 3; -- delete Kiran's record