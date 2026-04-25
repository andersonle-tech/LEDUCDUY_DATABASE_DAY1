CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    customer_type VARCHAR(20) DEFAULT 'Normal' CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) DEFAULT 'completed' CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van An', '0901111222', 'Ha Noi', 'VIP'),
('Tran Thi Binh', '0902222333', 'Ho Chi Minh', 'Normal'),
('Le Hoang Cuong', '0903333444', 'Da Nang', 'VIP'),
('Pham Doan Dung', '0904444555', 'Hai Phong', 'Normal'),
('Vu Thi Em', '0905555666', 'Can Tho', 'Normal'),
('Hoang Van Phong', '0906666777', 'Nha Trang', 'Normal'),
('Ngo Thi Giao', '0907777888', 'Vung Tau', 'VIP');

INSERT INTO products (product_name, category, price, stock) VALUES
('Nuoc suoi Aquafina', 'Nuoc uong', 5000, 100),
('Coca Cola 320ml', 'Nuoc uong', 10000, 50),
('Nuoc ep cam Twister', 'Nuoc uong', 15000, 30),
('Snack khoai tay Lays', 'Do an vat', 12000, 40),
('Banh quy Danisa', 'Do an vat', 45000, 25),
('Keo mut Chupa Chups', 'Do an vat', 2000, 100),
('Hat dieu rang muoi', 'Do an vat', 60000, 20),
('Xa phong Lifebuoy', 'Do gia dung', 15000, 60),
('Giay ve sinh Bless You', 'Do gia dung', 35000, 40),
('Kem danh rang P/S', 'Do gia dung', 28000, 0);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20', 'completed'),
(2, '2026-04-21', 'completed'),
(3, '2026-04-22', 'cancelled'),
(4, '2026-04-23', 'completed'),
(5, '2026-04-24', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 5, 25000),
(1, 2, 2, 20000),
(1, 4, 1, 12000),
(2, 5, 1, 45000),
(2, 8, 2, 30000),
(3, 3, 3, 45000),
(3, 9, 1, 35000),
(4, 1, 10, 50000),
(4, 6, 5, 10000),
(4, 7, 1, 60000),
(5, 2, 3, 30000),
(5, 4, 2, 24000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;