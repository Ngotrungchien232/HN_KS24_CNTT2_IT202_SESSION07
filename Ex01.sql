create database ex07_01;
use ex07_01;

-- 1. tao bang customers
create table customers (
    id int primary key auto_increment,
    name varchar(100),
    email varchar(100)
);

-- 2. tao bang orders
create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(id)
);

-- 3. them du lieu mau (moi bang it nhat 7 dong)
insert into customers (name, email) values 
('nguyen van a', 'a@mail.com'), 
('tran thi b', 'b@mail.com'),  
('le van c', 'c@mail.com'),    
('pham van d', 'd@mail.com'),   
('hoang thi e', 'e@mail.com'), 
('do van f', 'f@mail.com'),     
('vu thi g', 'g@mail.com');     

insert into orders (customer_id, order_date, total_amount) values 
(1, '2024-01-01', 500000),
(2, '2024-01-02', 1200000),
(1, '2024-01-05', 300000), 
(3, '2024-01-10', 4500000),
(5, '2024-01-12', 150000),
(7, '2024-01-15', 2000000),
(2, '2024-01-18', 900000);   

-- 4. lay danh sach khach hang da tung dat don hang (dung subquery)
-- Logic: Lay tat ca khach hang co ID NAM TRONG danh sach ID cua bang orders
select * from customers 
where id in (
    select distinct customer_id 
    from orders
);