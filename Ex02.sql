create database ex07_02;
use ex07_02;

-- 1. Tao bang products
create table products (
    product_id int primary key auto_increment,
    product_name varchar(100),
    price decimal(10,2)
);

-- 2. Tao bang order_items
create table order_items (
    order_id int,
    product_id int,
    quantity int,
    foreign key (product_id) references products(product_id)
);

-- 3. Them du lieu mau (luu y phai co san pham e am de test)
insert into products (product_name, price) values 
('Laptop Dell', 20000000),    
('Chuot Logitech', 500000),  
('Ban phim co', 1500000),     
('Tai nghe Sony', 3000000),   
('Loa Bluetooth', 1000000);   

insert into order_items (order_id, product_id, quantity) values 
(101, 1, 1), 
(101, 2, 2), 
(102, 3, 1), 
(103, 1, 1); 

-- 4. Lay danh sach san pham DA TUNG DUOC BAN (dung Subquery + IN)
select product_id, product_name, price 
from products 
where product_id in (
    -- Subquery: Tra ve danh sach cac ID co mat trong bang order_items
    -- Ket qua se la (1, 2, 3)
    select distinct product_id 
    from order_items
);