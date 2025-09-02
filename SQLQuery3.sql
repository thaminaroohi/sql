create database studentdetails;
go 
use studentdetails;
create table student_types(
id int primary key,
name char(60),
age int,
address varchar(50)
 );

insert into student_types(id,name,age,address) values(1,'Thamina',20,'sivaganga'),(2,'Roohi',21,'Nk 2020'),(3,'Rathika',20,'madurai -67');
select *from student_types;
ALTER TABLE student_types
ADD mark INT;
UPDATE student_types SET mark = 95 WHERE id = 1;
UPDATE student_types SET mark = 88 WHERE id = 2;
UPDATE student_types SET mark = 90 WHERE id = 3;

update student_types set name='reema' where name='Rathika';
