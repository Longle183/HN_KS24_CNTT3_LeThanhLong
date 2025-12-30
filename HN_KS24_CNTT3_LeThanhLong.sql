create database exam_practice;
use exam_practice;

create table Students(
	student_id int primary key,
    name_id varchar(100) not null,
    email varchar(100),
    phone varchar(10)
);

create table Course(
	course_id int primary key,
    course_name varchar(100) not null,
    credits int check (Credits > 0)
);

create table Enrollment (
	student_id int,
    course_id int,
    grade float default 0,
    primary key (student_id, course_id),
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Course(course_id)
);

insert into Student (student_id, name_id, email, phone) values
(1, 'Lê Thành Long', 'a@gmail.com', '0901234567'),
(2, 'Hoang Thien Son', 'b@gmail.com', '0901234568'),
(3, 'Nguyễn Minh Duy', 'c@gmail.com', '0901234569'),
(4, 'Nguyễn Hoàng Nhật', 'd@gmail.com', '0901234560'),
(5, 'Hà Quang Huy', 'e@gmail.com', '0901234561');

insert into Course (course_id, course_name, credits) values
(101, 'Cơ sở dữ liệu', 3),
(102, 'Lập trình Java', 4),
(103, 'Mạng máy tính', 3),
(104, 'Hệ điều hành', 4),
(105, 'Phân tích thiết kế hệ thống', 3);

insert into Enrollment (student_id, course_id, grade) values
(1, 101, 8.5),
(2, 102, 7.0),
(2, 103, 6.5),
(3, 101, 9.0),
(4, 104, 8.0);