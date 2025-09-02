create database joi;

create table employee(employee_id int,name varchar(30),department_id int);

insert into employee(employee_id,name,department_id) values(1,'thamina',1),(2,'roohi',2),(3,'faridha',null);

create table department(department_id int,department_name varchar(50));

insert into department(department_id,department_name)values(1,'sales'),(2,'datamanage');

select e.employee_id,e.name, e.department_id
from employee e
inner join department d
on d.department_id = e.department_id;

select name,employee_id,department_name from employee right join department on employee.department_id=department.department_id;

select e.name ,e.department_id from employee e inner join department d on e.department_id=d.department_id;

select  e.name ,e.employee_id ,e.department_id from employee e left join department d on e.department_id=d.department_id;

create table country(department_name varchar(30),country varchar(30));

insert into country(department_name,country)values('sales','uk'),('datamanage','india');

select e.department_id,e.employee_id,e.name from employee e right join department d on d.department_id=e.department_id right join country c on d.department_name=c.department_name;