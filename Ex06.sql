create database  ex07_06;
use ex07_06;

-- 1. Tao bang orders
create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    total_amount decimal(10,2)
);

-- 2. Them du lieu mau (It nhat 5 dong)

insert into orders (customer_id, order_date, total_amount) values 
(1, '2024-05-01', 1000000),
(1, '2024-05-02', 1000000), 
(2, '2024-05-03', 500000), 
(3, '2024-05-04', 100000),  
(3, '2024-05-05', 100000);  

-- 3. Lay khach hang co tong tien mua > tong tien trung binh cua cac khach hang
-- Yeu cau: Dung GROUP BY, HAVING, AVG va Subquery (KHONG JOIN)

select 
    customer_id, 
    sum(total_amount) as tong_chi_tieu
from orders
group by customer_id
having tong_chi_tieu > (
    -- Subquery phuc tap (Nested Subquery)
    -- Muc tieu: Tinh ra con so "Trung binh chi tieu cua mot khach hang"
    
    select avg(tong_tien_tung_nguoi)
    from (
        -- Bang tam (Derived Table): Tinh tong tien cho moi nguoi truoc
        select sum(total_amount) as tong_tien_tung_nguoi
        from orders
        group by customer_id
    ) as bang_tam_doanh_thu -- Bat buoc phai dat Alias cho bang tam
);