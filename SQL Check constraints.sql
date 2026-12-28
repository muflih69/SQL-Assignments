show databases;
use world;
create table student(id int, name varchar(50),age int check(age>=18));
insert into student values(1,"tom",22),(2,"jerrry",17),(3,"jack",24),(4,"anna",18);
select * from student;
truncate table student;