CREATE DATABASE MiniMartB2;
USE MiniMartB2;


CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(15, 2) NOT NULL,
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(15, 2) NOT NULL,
    CONSTRAINT fk_detail_order FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_detail_product FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES 
('Nguyễn Văn A', '0911', 'Hà Nội', 'VIP'),    
('Trần Thị B', '0922', 'Hà Nội', 'VIP'),   
('Lê Văn C', '0933', 'TP HCM', 'Normal'), 
('Phạm Minh D', '0944', 'Đà Nẵng', 'Normal'), 
('Hoàng Lan E', '0955', 'Cần Thơ', 'Normal'), 
('Đặng Văn F', '0966', 'Hải Phòng', 'Normal'), 
('Bùi Thị G', '0977', 'Quảng Ninh', 'Normal'),
('Nguyễn Mạnh Hùng', '0988', 'Hải Phòng', 'Normal'), 
('Trần Văn Tú', '0989', 'Hà Nội', 'Normal'), 
('Nguyễn Thị Mai', '0990', 'Hà Nội', 'VIP'); 


INSERT INTO products (product_name, category, price, stock) VALUES 
('iPhone 15', 'Electronics', 25000000, 50), 
('Macbook M3', 'Electronics', 35000000, 20), 
('Chuột Logitech', 'Electronics', 450000, 100), 
('Áo thun', 'Fashion', 150000, 200), 
('Quần Jean', 'Fashion', 400000, 150), 
('Giày Sneaker', 'Fashion', 800000, 80), 
('Sữa tươi', 'Food', 15000, 500), 
('Bánh mì', 'Food', 20000, 300), 
('Snack', 'Food', 12000, 100), 
('Laptop Cũ', 'Electronics', 5000000, 0),
('Coca Cola', 'Nước giải khát', 12000, 100),     
('Pepsi', 'Nước giải khát', 11000, 50),       
('Nước cam ép', 'Nước giải khát', 25000, 30),   
('Trà sữa chai', 'Nước giải khát', 55000, 20), 
('Nước suối', 'Nước giải khát', 5000, 0);      


INSERT INTO orders (customer_id, status) VALUES 
(1, 'completed'), 
(2, 'completed'), 
(3, 'completed'), 
(8, 'completed'), 
(10, 'cancelled'); 


INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES 
(1, 11, 2, 24000), 
(1, 12, 1, 11000), 
(1, 7, 2, 30000),
(2, 4, 1, 150000), 
(2, 5, 1, 400000), 
(2, 13, 2, 50000),
(3, 8, 2, 40000), 
(3, 9, 3, 36000),              
(4, 11, 5, 60000), (4, 3, 1, 450000),         
(5, 14, 1, 55000), (5, 7, 2, 30000);            

-- Cau 1
-- cau1
select sum(total_price) as Tong_tien from order_details
join orders on order_details.order_id = orders.id
where orders.status = 'completed';

-- cau 2
select category as 'Tên Danh Mục', sum(stock) as ' Số lượng SP', avg(price) as 'Giá trung bình'
from products
group by category;


-- cau 3
select full_name, sum(ord.total_price) as 'Tổng tiền đã chi'
from order_details ord
join orders o on ord.order_id = o.id
join customers c on o.customer_id = c.id
group by full_name
having sum(ord.total_price) > 500;

-- cau 4 
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);