
CREATE DATABASE practice_db;
GO


USE practice_db;
GO


CREATE TABLE studentmaster(
    studentid INT CONSTRAINT pk_studentmaster_studentid PRIMARY KEY,
    studentname VARCHAR(20),
    contactname VARCHAR(40),
    addresscity VARCHAR(20),
    postalcode BIGINT,
    country CHAR(45),
    mobileno BIGINT
);


ALTER TABLE studentmaster 
ADD isactive BIT CONSTRAINT df_studentmaster_isactive DEFAULT 1;

alter table studentmaster drop  constraint df_studentmaster_isactive;

ALTER TABLE studentmaster
ADD CONSTRAINT df_studentmaster_isactive 
DEFAULT 1 FOR isactive;
