show databases;
use world;
create table parentable(company_id int primary key,company_name varchar (50));
insert into parentable values(1,"google"),(2,"apple");
select * from parentable;

create table childtable(employee_id int primary key,employeename varchar(50),company_id int,foreign key(company_id)references parentable(company_id));
insert into childtable values(101,"jhon",1),(102,"alan",2);
desc childtable;
select*from childtable;

create database college;
use college;
create table student(
	id int,
    name varchar(50),
    age int,
    email varchar(100)
);
insert into student values
	(1,"rahul",20,"rahul@gmail.com"),
    (2,"anu",21,"anu@gmail.com"),
    (3,"arun",22,"arun@gmail.com");
select*from student;
CREATE UNIQUE INDEX unique_email
ON Student (Email);

INSERT INTO Student
VALUES (5, 'Amall', 23, 'anu@gmail.com');