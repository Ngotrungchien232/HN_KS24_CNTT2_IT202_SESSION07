create database  ex07_05;
use ex07_05;

-- 1. Tao bang customers
create table customers (
    id int primary key auto_increment,
    name varchar(100),
    email varchar(100)
);

-- 2. Tao bang orders
create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(id)
);

-- 3. Them du lieu mau (Tao ra 1 khach hang mua nhieu nhat de test)
insert into customers (name, email) values 
('Nguyen Van A', 'a@mail.com'),
('Tran Thi B', 'b@mail.com'),
('Le Van C', 'c@mail.com'),
('Pham Thi D', 'd@mail.com'),
('Hoang Van E', 'e@mail.com');

insert into orders (customer_id, order_date, total_amount) values 
(1, '2024-04-01', 500000),   
(1, '2024-04-02', 500000),   

(2, '2024-04-03', 2000000),  
(2, '2024-04-04', 3000000),

(3, '2024-04-05', 100000),  
(4, '2024-04-06', 1500000), 
(5, '2024-04-07', 200000);   

-- 4. Tim khach hang co tong tien mua lon nhat (Subquery 3 cap)
-- Yeu cau: Dung SUM, MAX va KHONG JOIN

SELECT * FROM customers 
WHERE id = (
    -- CAP 2 (Giua): Tim xem ID nao co tong tien = con so MAX do
    SELECT customer_id 
    FROM orders 
    GROUP BY customer_id 
    HAVING SUM(total_amount) = (
        -- CAP 3 (Trong cung): Tim ra con so "Tong tien lon nhat" la bao nhieu?
        SELECT MAX(tong_tien_tung_nguoi) 
        FROM (
            -- Bang tam: Tinh tong tien cho tung nguoi truoc
            SELECT SUM(total_amount) as tong_tien_tung_nguoi 
            FROM orders 
            GROUP BY customer_id
        ) as bang_tam
    )
);