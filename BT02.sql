create schema BT02;
use BT02;

create table products (
id int auto_increment primary key,
name char (255)not null,
price decimal (12,2) not null,
category char (20) not null
);

insert into products (name, price, category)
values 
('apple', 40000, 'fruit'),
('spinach', 10000, 'vegetable');

delimiter //
create procedure sp_get_products_by_category (in category_input char (20))
begin
select * from products
where category = category_input;
end
// delimiter ;

CALL sp_get_products_by_category('vegetable');