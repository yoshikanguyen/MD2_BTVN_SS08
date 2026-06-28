create schema BT04;
use BT04;

create table orders (
id int auto_increment primary key,
total decimal (12,2) default 0
);

delimiter //
create procedure sp_check_order_value (total_in decimal (12,2))
begin

if total_in >= 5000000
then
select 'Đơn hàng giá trị cao' as noti;
else
select 'Đơn hàng bình thường' as noti;
end if;

end
// delimiter ;

call sp_check_order_value (3000000);
call sp_check_order_value (5000000);