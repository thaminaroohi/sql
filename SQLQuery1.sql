create database shop;

use shop;

create table customerdetails(
customer_id int  primary key ,
customer_name varchar(60),
customer_number int,
customer_mail varchar(90) unique
);

create table orders(
order_id int primary key,
order_number int,
amount int

);

insert into customerdetails(customer_id,customer_mail,customer_name,customer_number) values(1,'thamina@gmail.com','thamina',456789),(2,'roohi@gmail.com','roohi',345678),(3,'sanjitha@gmail.com','sanjitha',34567);
insert into orders(order_id,order_number,amount) values(8,90,900),(6,89,870),(4,89,540);

select *from customerdetails;
select *from orders;



