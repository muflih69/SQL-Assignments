use world;
select*from orders;
select product,amount, if(amount<5000, "low","high") as status from orders;
select product,amount, 
case
	when amount<=1000 then"low" 
    when amount<=10000 then"Medium" 
    else "High"
    end
    as status from orders;
    
    
    create table employees10
    (emp_id int,emp_name varchar(50),dept varchar(50),salary int,bonus int,performance varchar(20));
    desc employees10;
    insert into employees10 values(1,'Anjali','HR',30000,5000,'Good'),(2,'Rahul','IT',45000,null,'Excellent'),(3,'Sneha',null,35000,3000,'Good'),
								(4,'Arjun','Sales',28000,null,null),(5,'Meera','IT',50000,8000,'Excellent'),(6,'Faisal',null,32000,null,'Average');
	select emp_name, salary, 
    case
		when salary<30000 then "low"
        when salary<45000 then"medium"
        else "high"
        end
        as salary_category from employees10;
        
        select emp_name, salary, 
    case
		when salary<=30000 then salary*1.1
        when salary<45000 then salary *1.2
        else salary *1.3
        end
        as Bonus_salary from employees10;