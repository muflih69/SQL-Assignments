CREATE DATABASE SUBQUERY_PRACTICE;
USE SUBQUERY_PRACTICE;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance');

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    Dept_ID INT
);

INSERT INTO Employees VALUES
(101, 'Arun', 30000, 1),
(102, 'Rahul', 45000, 2),
(103, 'Anu', 35000, 2),
(104, 'Meera', 50000, 3),
(105, 'Vishnu', 28000, 1),
(106, 'Sneha', 60000, 3),
(107, 'Kiran', 40000, 4),
(108, 'Akhil', 55000, 2),
(109, 'Neha', 32000, 4),
(110, 'Ravi', 48000, 3);
select*from employees where salary>50000;
select avg(salary) from employees;
select emp_name,salary from employees where salary>(select avg(salary) from employees);
select emp_name,salary from employees where salary>42300;
select emp_name,salary from employees where salary=60000;
select emp_name,salary from employees where salary=(select max(salary) from employees);

select * from employees where salary=(select max(salary) from employees);
select emp_name,dept_id from employees where dept_id=(select dept_id from employees where emp_name="rahul");
select * from employees where salary<(select salary from employees where emp_name="meera");
select * from employees where salary>(select avg(salary) from employees where dept_id=(select dept_id from departments where dept_name="it"));
select * from employees where salary=(select min(salary) from employees);
select * from employees where salary=(select avg(salary) from employees);

select * from employees where dept_id in (select dept_id from employees where salary>50000);
select * from employees where dept_id not in (select dept_id from employees where salary>50000);
select * from employees where salary>(select dept_id in (select dept_id from employees where salary>"hr"));
select * from employees where salary>all(select dept_id in (select dept_id from employees where salary>"hr"));








