create database btth2;
use btth2;

create table employees (
	EmpId int primary key auto_increment,
    EmpName  varchar(80),
    Salary  int,
    DeptId  int,
    Phone varchar(11)
);

insert into employees
values
(101,'Nguyễn Thị Mai',800,1,'0901112233'),
(102,'Trần Văn Hùng',400,2,'0912223344'),
(103,'Lê Hoàng Phúc',1500,1,'0923334455'),
(104,'Nguyễn Tuấn Anh',2500,3,'0934445566'),
(105,'Phạm Trà My',600,2,'0945556677');

select * from employees 
where Salary > 800;

select * from employees
where Salary between 500 and 1500;

select * from employees
where DeptId in (1,3);

select * from employees
where EmpName like 'Nguyễn%';

select EmpId,EmpName,Salary,
case
		when Salary < 500 then 'Thực tập' 
		when Salary < 1000 then 'Nhân viên' 
		when Salary < 2000 then 'Trưởng nhóm' 
		else 'Quản lý'
	end as SalaryLevel
from employees;
    
