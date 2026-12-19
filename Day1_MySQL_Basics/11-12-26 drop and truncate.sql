use college_db;
SHOW TABLES;
CREATE TABLE department_copy AS
SELECT * FROM department;
/* This SQL command creates a new table named department_copy by copying all records and columns from the existing department table */
INSERT INTO department_copy
(department_id, department_name)
VALUES
(101, 'COMPUTER SCIENCE'),
(102, 'COMMERCE'),
(103, 'MATHEMATICS');
DESC DEPARTMENT;
TRUNCATE TABLE DEPARTMENT_COPY;
create temporary table temp_test (id int primary key, note varchar(50));
insert into temp_test values (1,'testing');
select * from temp_test;
drop table temp_test;
drop table if exists department_copy;
show tables;
drop table department;



