create database september;

create table customer_d(

id int constraint pk_customer primary key,

name char(40),
number bigint ,
contact bigint ,
email_id varchar(67) unique,
country char(89),
postal int,
salary int,
company_name char(68)
);

insert into customer_d(id,name,number,contact,email_id,country,postal,salary,company_name) values(1,'A',4567,654,'thsmi123@gmail.com','uk',2345,10000,'digisme'),
(2,'B',4597,6154,'thAHmi123@gmail.com','USA',23845,90000,'digisme'),(3,'C',4517,954,'thsmi1234@gmail.com','INDIA',2345,80000,'digisme_my'),(4,'D',4507,644,'smi123@gmail.com','india',23495,70000,'infotech'),(0,'r',457,54,'thsmi123e@gmail.com','honk',235,50000,'digisme_sg'),(8,'u',487,5455,'thsmi123e5@gmail.com','australia',235,50000,'digisme_aus'),(7,'n',45117,5334,'thami123e@gmail.com','newzland',235,50000,'digisme_nz');


select *from customer_d;

select *from customer_d;

update customer_d set company_name='digisme_hk' where id=1;

select name,email_id,AVG(salary) as average_salary,company_name from customer_d  group by company_name having AVG(salary)  >600;

select *from customer_d d where id=1;
create table customerorders(id int constraint fk_customerorders_customerid references customer_d(id),orderid int  constraint pk_customerorders_orderid primary key,orderamount money  constraint df_customerorder_orderamount default 0,order_date  datetime);


insert into customerorders(id,orderid,orderamount,order_date) values
(1,3,400,'2025-02-01 01:00:00'),
(2,4,300,'2025-03-03 12:34:10'),
(3,5,500,'2025-01-31 07:00:00'),
(4,6,400,'2025-01-01 02:00:00'),
(5,7,300,'2025-03-06 11:04:10'),
(6,8,500,'2025-08-11 08:00:00');

select ID,orderid,orderamount ,order_date from customerorders orderby order_date;


drop table customerorders
select *from customerorders;



drop table customer_d