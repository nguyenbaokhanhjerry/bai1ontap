CREATE DATABASE MiniMartDB;
USE MiniMartDB;

-- 1. Tạo 4 bảng với các ràng buộc cần thiết.
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type VARCHAR(10) 
        CHECK (customer_type IN ('Normal', 'VIP')) 
        DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) 
        CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- 2. Thêm dữ liệu theo điều kiện
-- 7 khách hàng: Trong đó có ít nhất 2 khách VIP, và 2 khách chưa từng mua hàng
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '090000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '090000002', 'Hai Phong', 'Normal'),
('Le Van C', '090000003', 'Da Nang', 'VIP'),
('Pham Thi D', '090000004', 'HCM', 'Normal'),
('Hoang Van E', '090000005', 'Hue', 'Normal'),
('Do Thi F', '090000006', 'Can Tho', 'Normal'),
('Bui Van G', '090000007', 'Ha Noi', 'Normal');

-- 10 sản phẩm: Thuộc 3 danh mục khác nhau . Cố tình để 1 sản phẩm có stock = 0.
INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 20000, 50),
('Banh mi', 'Food', 10000, 100),
('Nuoc ngot', 'Drink', 15000, 80),
('Tra sua', 'Drink', 30000, 60),
('Mi goi', 'Food', 5000, 200),
('Xa phong', 'Household', 25000, 40),
('Nuoc rua chen', 'Household', 35000, 30),
('Dau goi', 'Household', 60000, 20),
('Cafe', 'Drink', 40000, 70),
('Banh keo', 'Food', 12000, 0);

-- 5 đơn hàng: Trong đó có ít nhất 1 đơn trạng thái 'cancelled'.
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-01-10', 'completed'),
(2, '2024-01-11', 'completed'),
(3, '2024-01-12', 'completed'),
(4, '2024-01-13', 'cancelled'),
(1, '2024-01-14', 'completed');

-- 12 chi tiết đơn hàng: Đảm bảo 1 đơn hàng có chứa 2-3 sản phẩm khác nhau.
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 2, 1, 10000),
(2, 3, 2, 30000),
(2, 4, 1, 30000),
(3, 5, 5, 25000),
(3, 6, 1, 25000),
(3, 7, 1, 35000),
(4, 8, 1, 60000),
(4, 9, 2, 80000),
(5, 1, 3, 60000),
(5, 2, 2, 20000),
(5, 3, 1, 15000);

-- Khách hàng vừa mua mất 5 sản phẩm có ID = 1. Hãy viết lệnh để trừ đi 5 đơn vị trong cột stock của sản phẩm đó.
UPDATE products
SET stock = stock - 5
WHERE id = 1;
