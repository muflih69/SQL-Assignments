create database demo;
use demo;
create table department(dpt_id int primary key,dpt_name varchar(100));
insert into department values(1,"HR"),(2,"IT"),(3,"Finance"),(4,"Marketing");
select * from department;
create table employee(emp_id int primary key,emp_name varchar(50),dpt_id int,foreign key (dpt_id) references department (dpt_id));
insert into employee values(101,"Arun",1),(102,"Amal",2),(103,"Anu",3),(104,"Rahul",2),(105,"Meera",null);
select* from employee;

select employee.emp_id,employee.emp_name,department.dpt_name from  employee inner join department on employee.dpt_id=department.dpt_id;
select employee.emp_id,employee.emp_name,department.dpt_name from  employee left join department on employee.dpt_id=department.dpt_id;
select employee.emp_id,employee.emp_name,department.dpt_name from  employee right join department on employee.dpt_id=department.dpt_id;
select employee.emp_id,employee.emp_name,department.dpt_name from  employee left join department on employee.dpt_id=department.dpt_id 
union
select employee.emp_id,employee.emp_name,department.dpt_name from  employee right join department on employee.dpt_id=department.dpt_id;
select employee.emp_id,employee.emp_name,department.dpt_name from  employee cross join department;