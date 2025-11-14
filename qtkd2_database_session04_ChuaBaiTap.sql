Update Employee
set emp_salary = 4800
where emp_id = 2;
Update Employee
set hiredate = '2021-08-01'
where firstName = 'David';

/*        SESSION 04 - BÀI TẬP TỔNG HỢP        */
-- Tạo và sử dụng CSDL quản lý nhân sự
create database HR_Management;
use HR_Management;
-- Tạo các bảng
create table Department(
	dept_id int primary key auto_increment,
    dept_name varchar(100) not null unique
);
create table Employee(
	emp_id int primary key auto_increment,
    emp_full_name varchar(100) not null,
    emp_email varchar(200) not null unique,
    emp_hire_date date,
    dept_id int,
    foreign key(dept_id) references Department(dept_id)
);

-- Thêm dữ liệu vào các bảng
insert into department(dept_name)
values('Nhân sự'),
('Kế toán'),
('IT');
select * from department;
insert into Employee(emp_full_name, emp_email, emp_hire_date, dept_id)
values('Trần Văn An','antv@rikkei.edu.vn','2024-06-24',1),
('Lê Thị Bích','bichlt@rikkei.edu.vn','2023-02-20',2);
select * from employee;
select * from employee where dept_id = 3;
set sql_safe_updates = 0;
update employee
set dept_id = 1
where emp_full_name = 'Trần Văn An';
delete from employee where emp_full_name = 'Lê Thị Bích';




