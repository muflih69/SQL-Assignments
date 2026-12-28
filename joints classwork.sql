use world;
create table customer(customerid int primary key,customername varchar(50),city varchar(50),Email varchar(100));
create table orders(orderid int,customerid int,foreign key(customerid) references customer(customerid),orderdate date,product varchar(100),amount int,orderstatus varchar(100));
select*from customer;
select*from orders;
select customer.customername,customer.city,orders.product,orders.amount from orders inner join customer on customer.customerid=orders.customerid;
select customer.customername,orders.product from orders inner join customer on customer.customerid=orders.customerid where orders.amount>3000 ;
select customer.customername,orders.product,orders.orderid from customer left join orders on customer.customerid=orders.customerid;
select orders.orderid,customer.customername,customer.city from orders left join customer on customer.customerid=orders.customerid;

