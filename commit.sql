create table student(id int,name varchar(30),class char(1),section char(1),mark int);

insert into student(id,name,class,section,mark)values(1,'thamina','A','a',85),(2,'roohi','A','a',65),(3,'sanjitha','A','b',89),(4,'reema','A','b',90),(5,'ahadh','B','a',76),(6,'yahya','B','A',45);


select class,section,SUM(mark) mark from student group by class,section with cube;

begin transaction
delete from student where id=3
rollback 
select id from student
commit

SELECT id, name
FROM student
ORDER BY id
OFFSET 1 ROWS
FETCH NEXT 4 ROWS ONLY;
