create database Exam;
use exam;
create table employee(employeeid int primary key,employee_name varchar(50) not null,age int,email varchar(100) unique,department varchar(100) default "data analytics",salary int not null);
insert into employee (employeeid,employee_name,age,email,salary) values(101,"tom",24,"tom@gmail.com",55000),(102,"jerry",20,"jerry@gmail.com",40000),(103,"tony",45,"tony@gmail.com",80000),
(104,"bruce",40,"bruce@gmail.com",70000);
select* from employee;
select* from electronicssales;
select * from electronicssales  order by totalamount desc;
select product,sum(totalamount) as total_revenue from electronicssales group by product;
select product,sum(totalamount) as total_revenue from electronicssales group by product order by total_revenue desc;
select city,avg(totalamount) from electronicssales group by city;
select customer,sum(totalamount) from electronicssales group by customer order by sum(totalamount) desc;


