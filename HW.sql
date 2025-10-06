show databases;
use itvedant;
create table Course( C_id int Primary key, C_name varchar(50));
desc course;

insert into Course
values(1,"Data Science"),
(2,"Data Analytics"),
(3,"Java Full Stack"),
(4,"MERN Stack"),
(5,"Git and Github");

select * from Course;

drop table Faculty;

create table Faculty(
C_id int,
F_id int primary key,
F_name varchar(50),
Foreign key (C_id) References Course(C_id)
);
desc Faculty;

insert into Faculty
values(1,1,"Om"),
(2,2,"Priyanka"),
(3,3,"Yogesh"),
(4,4,"Onkar"),
(5,5,"Mandar");

select * from Faculty;

create table Student(
S_id int primary key,
C_id int,
S_name varchar(50),
Foreign key (C_id) References Course(C_id)
);


insert into Student
values(1,1,"Manasi"),
(2,1,"Swapnaja"),
(3,3,"Mrunali"),
(4,2,"Yash"),
(5,1,"Gandhar");

select * from student;