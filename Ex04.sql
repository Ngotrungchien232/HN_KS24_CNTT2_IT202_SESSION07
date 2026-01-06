create database  ex07_04;
use ex07_04;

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

-- 3. Them du lieu mau (Customers: 5 nguoi)
insert into customers (name, email) values 
('Nguyen Van A', 'a@mail.com'),
('Tran Thi B', 'b@mail.com'),
('Le Van C', 'c@mail.com'),
('Pham Thi D', 'd@mail.com'), 
('Hoang Van E', 'e@mail.com');

-- Them du lieu mau (Orders: 6 don hang)
insert into orders (customer_id, order_date, total_amount) values 
(1, '2024-03-01', 500000),  
(1, '2024-03-02', 300000),  
(2, '2024-03-05', 1200000), 
(3, '2024-03-10', 4500000), 
(3, '2024-03-12', 150000), 
(5, '2024-03-15', 200000); 

-- 4. Hien thi ten va so luong don hang (Dung Subquery trong SELECT)
-- Yeu cau: KHONG JOIN, KHONG GROUP BY
select 
    c.name, 
    c.email,
    (
        -- Subquery tuong quan: Dem trong bang orders nhung don hang 
        -- ma customer_id bang voi id cua khach hang hien tai (c.id)
        select count(*) 
        from orders o 
        where o.customer_id = c.id
    ) as total_orders
from customers c;