/***************** SESSION 05*********************/
/*
	SELECT: Lấy những dữ liệu gì
		- column1, column2, ....
        - *: đại diện cho tất cả các cột trong bảng
        - Sử dụng các hàm tính toán: min, max, sum, avg, count
        - Sử dụng các toán tử toán học: +, -, *, /
        - distinct: lấy các dữ liệu không trùng lặp
    FROM: Lấy dữ liệu từ bảng nào
*/
create database qtkd2_session06;
use qtkd2_session06;
create table student(
	student_id int primary key auto_increment,
    student_name varchar(100) not null,
    student_age int,
    student_city varchar(100)
);
insert into student(student_name,student_age,student_city)
values ('Trần Bảo An',20,'Hà Nội'),
('Lê Thanh Thùy',18,'Đà Nẵng'),
('Nguyễn Minh Hạnh',21,'Hà Nội'),
('Đào Hà Quyên',20,'HCM'),
('Nguyễn Trần Tùng',20,'Đà Nẵng'),
('Đinh Ngọc Diệp',23,'HCM'),
('Lê Văn An',21,'Hà Nội'),
('Nguyễn Duy Anh',25,'Hà Nội');
select * from student;
-- 1. Lấy thông tin sinh viên gồm mã, tên, thành phố
select s.student_id, s.student_name, s.student_city
from student as s;
-- 2. Lấy tất cả thông tin sinh viên
select *
from student;
-- 3. Lấy tuổi lớn nhât, nhỏ nhất, trung bình tuổi, tổng tuổi, số lượng sinh viên
select max(s.student_age) as 'MAX_AGE', min(s.student_age) as 'MIN_AGE', avg(s.student_age), sum(s.student_age), count(s.student_id)
from student s;
-- 4. Lấy ra tuổi mụ của sinh viên gồm: mã, tên, tuổi mụ
select s.student_id, s.student_name, s.student_age + 1
from student s;
-- 5. Lấy ra các thành phố có sinh viên sinh sống
select distinct s.student_city
from student s;

-- 6. Lấy thông tin sinh viên: mã, tên, tuổi
select s.student_id,s.student_name, s.student_age
from student s;
-- 7. Lấy tất cả thông tin sinh viên
select *
from student;
-- 8. Lấy tuổi lớn nhất và nhỏ nhất của sinh viên
select max(s.student_age) as 'Max_age', min(s.student_age) as 'Min_age'
from student s;
-- 9. Lấy ra các tuổi của sinh viên (không trùng lặp)
select distinct s.student_age
from student s;

/*
	WHERE: Điều kiện để lấy dữ liệu
    - Điều kiện --> kết quả: đúng (true) hoặc sai (false)
		+ Sử dụng các toán tử quan hệ: >, <, >=, <=, <>, =
        10>5 --> true
        10=10 --> true
        10>10 --> false
    - Biểu thức điều kiện: gồm nhiều điều kiện kết hợp qua toán tử:
		+ Quan hệ: AND, OR, NOT
        + Kết quả: true hoặc false
        10 > 5 and 10=10: true
        10>5 and 10<8: false
        10>5 or 10<8: true
		- Các từ khóa sử dụng trong where:
			+ between: a between 10 and 20
            + in: a in (5,10,15,20)
            + like: so sánh chuỗi
				- %: đại diện cho 0, 1 hoặc nhiều ký tự bất kỳ
                - _: đại diện cho 1 ký tự bất kỳ
*/
-- 10. Lấy thông tin sinh viên có tuổi lớn hơn 19: mã, tên, tuổi
select s.student_id, s.student_name, s.student_age
from student s
where s.student_age>19;
-- 11. Lấy tất cả thông tin sinh viên có tuổi nằm trong khoảng từ 20 đến 23
select *
from student s
where s.student_age>=20 and s.student_age<=23;
-- 12. Lấy tất cả thông tin sinh viên có tuổi nhỏ hơn 20 hoặc lớn hơn 23
select *
from student s
where s.student_age<20 or s.student_age>23;
-- 13. Lấy tất cả sinh viên có tuổi trong khoảng 19 đến 23
select *
from student s
where s.student_age between 19 and 23;
-- 14. Lấy các sinh viên có tuổi 18 hoặc 23
select *
from student s
where s.student_age in (18,23);
-- 15. Lấy các sinh viên có tên là Đinh Ngọc Diệp
select *
from student s
where s.student_name like 'Đinh Ngọc Diệp';
-- 16. Lấy các sinh viên có tên bắt đầu là Nguyễn
select *
from student s
where s.student_name like 'Nguyễn%';
-- 17. Lấy các sinh viên có tên là Tùng
select *
from student s
where s.student_name like '%Tùng';
-- 18. Lấy các sinh viên có ký tự thứ là g
select *
from student s
where s.student_name like '_g%';
/*
	ORDER BY: Sắp xếp dữ liệu
		- ASC: tăng dần
        - DESC: giảm dần
*/
-- 19. Sắp xếp các sinh viên theo tuổi tăng dần
select *
from student s
order by s.student_age ASC;
-- 20. Sắp xếp các sinh viên tuổi tăng dần, sinh viên bằng tuổi thì sắp xếp theo tên giảm dần
select *
from student s
order by s.student_age, s.student_name DESC;
/*
	LIMIT, OFFSET
    - LIMIT: lấy bao nhiêu dữ liệu
    - OFFSET: Từ vị trí nào
*/
-- 21. Lấy 3 sinh viên đầu tiên trong bảng student
select *
from student
limit 3;
-- 22. Lấy 3 sinh viên từ vị trí 2
select *
from student
limit 3 offset 2;



