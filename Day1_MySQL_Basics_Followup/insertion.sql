use college_db;
insert into department(department_name,building)values('science','block c'),('arts','block d');
	insert into student(student_name,email,age,admission_date,department_id)values('priya_sharma','priya@gmail.com',19,'2026-06-15',1),('rahul_nair','rahul@gmail.com',22,'2025-06-01',2),('meera_joseph','meera@gmail.com',20,'2026-07-10',1),('amith_singh','amith@gmail.com',18,'2026-06-20',3);
    insert into course(course_name,course_code,duration,course_fee,status)values('bsc_computerscience','csc101',3,45000.00,'active'),('bcom','cm101',3,30000.00,'active'),('ba_english','en101',3,25000.00,'inactive');
    SET SQL_SAFE_UPDATES = 0;
update student set department_id=2 where student_name = "arun_kumar";
update course set course_fee = course_fee * 1.10;
delete from student where  student_name = 'amith_singh';
delete from course where course_id = 3;
alter table student add column phone_number varchar(15);
alter table student modify column student_name varchar(100);
alter table department drop column building;
select * from student where age > 20 and department_id = 1:
select * from student where email like '%@gmail.com';
select * from student order by admission_date desc;
select count(*) from student;
select avg(age) from student;
select department_id,count(*) as total_students from student group by department_id;
select student.student_name,student.email,department.department_name from student inner join department on student.department_id = department.department_id;

