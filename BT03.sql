create schema BT03;
use BT03;

create table employees (
id int auto_increment primary key,
name char (255) not null,
salary decimal (12,2) default 0
);

insert into employees (name, salary)
values 
('Abby',10000000),
('Bobby', 12300000),
('Cathy', 16700000);

delimiter //
create procedure sp_get_avg_salary ()
begin
select avg(salary) as avg_salary
from employees;
end
// delimiter ;

call sp_get_avg_salary ();