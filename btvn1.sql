CREATE DATABASE mini_mart;
USE mini_mart;


CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255),
    type VARCHAR(10)  -- Normal / VIP
);


CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20), -- completed / cancelled
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


INSERT INTO customers (full_name, phone, address, type) VALUES
('Nguyen Van Dat', '0911', 'Ha Noi', 'VIP'),
('Tran Minh Duc', '0912', 'Ha Noi', 'Normal'),
('Le Thi Hoa', '0913', 'Hai Phong', 'VIP'),
('Pham Quang Huy', '0914', 'Da Nang', 'Normal'),
('Do Thi Lan', '0915', 'Hue', 'Normal'),
('Nguyen Tuan Anh', '0916', 'HCM', 'Normal'),
('Bui Van Nam', '0917', 'Hai Duong', 'Normal');


INSERT INTO products (product_name, category, price, stock) VALUES
('Mi tom Hao Hao', 'Food', 5000, 100),
('Tra sua tran chau', 'Drink', 35000, 20),
('Banh mi trung', 'Food', 15000, 30),
('Dau goi Clear', 'Cosmetic', 90000, 10),
('Xa phong Lifebuoy', 'Cosmetic', 15000, 0), -- het hang
('Kem danh rang P/S', 'Cosmetic', 25000, 25),
('Vo hoc sinh', 'Stationery', 12000, 50),
('But bi Thien Long', 'Stationery', 5000, 80),
('But chi', 'Stationery', 3000, 60),
('Tay', 'Stationery', 2000, 40);


INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-10', 'completed'),
(2, '2026-04-11', 'completed'),
(3, '2026-04-12', 'cancelled'),
(4, '2026-04-13', 'completed'),
(5, '2026-04-14', 'completed');


INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 5, 25000),
(1, 2, 1, 35000),

(2, 3, 2, 30000),
(2, 4, 1, 90000),

(3, 5, 1, 15000),
(3, 6, 1, 25000),

(4, 7, 2, 24000),
(4, 8, 3, 15000),
(4, 9, 1, 3000),

(5, 1, 2, 10000),
(5, 10, 2, 4000),
(5, 2, 1, 35000);


UPDATE products
SET stock = stock - 5
WHERE id = 1;
