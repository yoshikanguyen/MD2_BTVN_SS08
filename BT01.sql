create schema BT01;
use BT01;

create table students (
id int auto_increment primary key,
name char (255),
class char (10)
);

delimiter //
create procedure sp_get_all_students ()
begin
select id, name, class
from students;
end
// delimiter ;

call sp_get_all_students ();