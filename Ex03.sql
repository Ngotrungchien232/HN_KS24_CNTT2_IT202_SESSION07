create database  ex07_03;
use ex07_03;

-- 1. Tao lai bang orders (nhu bai truoc)
create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    total_amount decimal(10,2)
);

-- 2. Them du lieu mau (It nhat 5 dong)
-- Can chon so lieu sao cho co cai thap, co cai cao hon trung binh de de kiem tra
insert into orders (customer_id, order_date, total_amount) values 
(1, '2024-02-01', 100000),  
(2, '2024-02-02', 200000),  
(3, '2024-02-03', 500000),  
(1, '2024-02-04', 900000),  
(2, '2024-02-05', 1500000); 

-- 3. Lay danh sach don hang co gia tri > gia tri trung binh
select id, order_date, total_amount 
from orders 
where total_amount > (
    -- Subquery: Tinh ra con so trung binh cua ca bang
    -- Ket qua tra ve 1 so duy nhat (Scalar)
    select avg(total_amount) 
    from orders
);