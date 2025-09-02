CREATE DATABASE customerdatabasedetails;


CREATE TABLE customerstable (
    customerID INT PRIMARY KEY,
    customerName VARCHAR(200),
    contactname VARCHAR(200),
    address VARCHAR(400),
    city CHAR(300),
    postalcode VARCHAR(400),
    country CHAR(300),
	price int

);
INSERT INTO customerstable (customerID, customerName, contactname, address, city, postalcode, country)
VALUES
(1, 'Alfreds Futterkiste', 'Maria Anders', 'Obere Str. 57', 'Berlin', '12', 'Germany'),
(2, 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Avda. de la Constitución 2222', 'México D.F.', '0', 'Mexico'),
(3, 'Antonio Moreno Taquería', 'Antonio Moreno', 'Mataderos 2312', 'México D.F.', '3', 'Mexico'),
(4, 'Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
(5, 'Berglunds snabbköp', 'Christina Berglund', 'Berguvsvägen 8', 'Luleå', 'S-958 22', 'Sweden1');

ALTER TABLE customerstable
ALTER COLUMN customerName VARCHAR(100);

ALTER TABLE customerstable
ALTER COLUMN contactname VARCHAR(100);

alter table customerstable
alter column country varchar(20);


update customerstable set country='Germany' where country='Sweden';

SELECT * FROM customerstable;
select country  from customerstable;

select price from customerstable order by price asc;
select distinct country from customerstable;


update customerstable set price=900 where customerID=1;
update customerstable set price=100 where customerID=2;
update customerstable set price=800 where customerID=3;
update customerstable set price=90 where customerID=4;
update customerstable set price=990 where customerID=5;

update customerstable set customerName='toohi' where customerID=1;
update customerstable set customerName='hi' where customerID=3;


select customerName,customerID from customerstable where customerID=1 and customerName like 'R%' or customerName like 't%';

select customerID  from customerstable where   customerID<>1;

