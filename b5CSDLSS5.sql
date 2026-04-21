create database ss5_bt5;
use ss5_bt5;

create table users (
    user_id int auto_increment primary key,
    customer_name varchar(100) not null,
    total_orders int default null
);

insert into users (customer_name, total_orders)
values
('khach a', 600),
('khach b', 250),
('khach c', 80),
('khach d', null);

-- de re nhanh logic trong sql dung tu khoa:
-- case when ... then ... else ... end
/* Giai thich luong bat du lieu null:
1. lay gia tri total_orders
2. kiem tra:
   - neu null → doi thanh 0
   - neu khong null → giu nguyen
3. dua gia tri sau khi xu ly vao case when
4. xep hang binh thuong */

-- code hoan chinh:
select 
    customer_name,
    case
        when ifnull(total_orders, 0) > 500 then 'kim cuong'
        when ifnull(total_orders, 0) between 100 and 500 then 'vang'
        else 'bac'
    end as xep_hang
from users;