create database practice_1;
use practice_1;

create table student (
	 student_id int not null primary key,
    full_name varchar(100) not null,
    email varchar(100) unique,
    phone_number varchar(10) unique
);

create table course (
	course_id int primary key not null,
    course_name varchar(100) not null,
    credits int check (credits > 0)
);
 create table enrollment(
 student_id int not null,
    course_id int not null,
    grade float default 0,
    primary key (student_id, course_id),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
 );
 
 -- Them 5 ban ghi
 insert into student (student_id, full_name,email,phone_number )
 values 
(1, 'Nguyen Van A', 'a@gmail.com', '0865004828'),
(2, 'Nguyen Van B', 'b@gmail.com', '0865885828'),
(3, 'Nguyen Van C', 'c@gmail.com', '0395004828'),
(4, 'Nguyen Van D', 'd@gmail.com', '0869564828'),
(5, 'Nguyen Van E', 'e@gmail.com', '0865004889');
 
 insert into course (course_id, cours_name, credits)
 values
 (101, 'Toan', 3),
 (102, 'Ly', 3),
 (103, 'Anh', 6),
 (104, 'Van', 3),
 (105, 'Sinh', 2);
 
 insert into enrollment (student_id, course_id, grade)
 values
(1, 101, 9.5),
(2, 102, 8.5),
(3, 103, 5.3),
(4, 104, 6.0),
(5, 105, 7.5);
--  cap nhat lenh
update enrollment 
set grade = 9.0 
where student_id = 2 and course_id = 103;
-- truy van
select full_name, email, phone_number from student;
-- xoa
delete from course where course_id = 101; 	
-- lỗi vì đnag có sinh viên đăng kí muốn xóa phải xóa ở enrollment trước
