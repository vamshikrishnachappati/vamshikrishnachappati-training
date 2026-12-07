Create table with name Student:
 create table student(sid int, sname varchar(20), age int, course varchar(20), fees int, location varchar(20));

Insert records into Student table:
insert into student values(101, 'ram', 24, 'java', 12000, 'hyderabad'); 
insert into student values(102, 'amar', 27, 'c', 5000, 'pune');
insert into student values(103, 'satya', 21, 'python', 9000, 'chennai'); 
insert into student values(104,'pavan',28,'android',8000, 'hyderabad');
 insert into student values(105, 'harin', 22, 'java', 12000, 'bangalore');
  insert into student values(106, 'swathi', 19, 'android', 8000, 'chennai');
   insert into student values(107, 'raji', 20, 'c', 5000, 'pune');
insert into student values(108, 'jaya', 25, 'java', 12000, 'hyderabad');
 insert into student values(109, 'harsha', 29, 'python', 9000, 'chennai'); 
 insert into student values(110, 'vijaya', 20, 'java', 12000, 'hyderabad');

Display all records from Student table: 
 select * from student;

Display only student name column from Student table:
  select sname from student;
 
Display student details with name='harin'
 select * from student where sname='harin';

Display students belongs to location ‘Hyderabad’
select * from student where location='hyderabad';

Display name and age of students whose location either ‘Hyderabad’ or ‘Pune’
select sname, age from student where location='hyderabad' or location='pune';

Display student names whose age greater than 25 
 select sname from student where age > 25;

Display students belongs to hyderbad or pune or chennai:
select sname from student where location in ('hyderabad', 'pune', 'chennai');

Display all student details except pune location: 
select * from student where location != 'pune';

Display student details from age 23 to 26:
 select * from student where age between 23 and 26;

Display student detail with age less than 23 and greater than 26:  select * from student where age not between 23 and 26;

Display student details whose age not between 23 and 26: 
select * from student where age not between 23 and 26;
 
Display student details belongs to hyderbad whose age not between 23 and 26
SQL> select * from student where age not between 23 and 26 and location='hyderabad';

Display number of records in Student table:
  select count(*) from student;

 Display minimum age among all students:
  select min(age) from student;

Display all locations in student table:
 select distinct location from student;

Display count of locations in student table:
select count(distinct location) from student;

Display student names in ascending order:
 21select sname from student order by sname asc;

Display student names by age in descending order: 
 select sname, age from student order by age desc;

Display student names whose age from 25 with age(ascending oder) :  select sname, age from student where age>=25 order by age;

Display student names in ascending order with age less than 25:
 select sname, age from student where age<=25 order by sname;

Display student details in descending order those who are not belongs to C and Java:
 select * from student where course not in('c', 'java') order by sname desc;
 
Display students count belongs to chennai location:
 select count(sname) from student where location='chennai';

Display student count belongs to both pune and bangalore locations:  select count(sname) from student where location in('pune', 'bangalore');

Display maximum age of all students belongs to hyderad location: select max(age) from student where location='hyderabad';

Display minimum age of all students not belongs to hyberabad and pune:
select min(age) from student where location not in('hyderabad', 'pune');

Display location and students count from students of each location:  select location, count(location) from student group by location;

Display location and students count from students of each location in descending order:
 select location, count(location) from student group by location order by location desc;

Display number of students in each group from student table: 
select course, count(course) from student group by course;

Number of students in each group only if count is more than 2:select course, count(course) from student group by course having count(course)>2;

Display maximum age of student in each location:
select location , max(age) from student group by location;

Display Min age among all students:
select min(age) from student;
