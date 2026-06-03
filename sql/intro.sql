-- creating database
CREATE DATABASE IF NOT EXISTS XYZ;
USE XYZ;

-- creating table
CREATE TABLE employee(
    id INT PRIMARY KEY ,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL
);


-- data insert into table
INSERT INTO employee(id,name,salary) VALUES(1,"adam",25000);
INSERT INTO employee (id,name,salary) VALUES(2,"bob",30000);
INSERT INTO employee(id,name,salary) VALUES(3,"casey",40000);

SELECT * FROM employee;

CREATE TABLE manager(
    id INT ,
    name VARCHAR(50),
    age INT NOT NULL ,
    city VARCHAR(50) NOT NULL ,
    PRIMARY KEY (id,name)
);


CREATE DATABASE if not exists collage;
USE collage;

INSERT INTO student(rollno, name, marks, grade, city)
VALUES (101,"anil",78,"c","pune");

INSERT INTO student(rollno, name, marks, grade, city) VALUES
(102,"bhumika",93,"A","Mumbai"),
(103,"chetan",85,"B","Mumbai"),
(104,"dhruv",96,"A","Delhi"),
(105,"emanuel",12,"F","Delhi"),
(106,"farah",82,"B","Delhi");

SELECT * FROM student;

--deleting multiple
DELETE FROM student
WHERE rollno IN(1,2,3,4);


SELECT rollno,name FROM student;

SELECT DISTINCT city FROM student;


-- Where clause

-- using operators
SELECT name,marks FROM student
WHERE marks+10>80;

SELECT * FROM student
WHERE marks>80 and city="Mumbai";

SELECT * FROM student
WHERE marks>80 or city="Delhi";

-- Between
SELECT * FROM student
WHERE marks BETWEEN 80 and 90;


-- use IN(use when multiple value need to compare),LIMIT(rows number limit)
SELECT rollno,name ,city FROM student
WHERE city IN ("Mumbai","Delhi") LIMIT 3;

SELECT rollno,name,city FROM student
WHERE city NOT IN("Mumbai","Delhi");


-- Order BY cluse(ASC,DESC)
SELECT * FROM student
ORDER BY marks ASC;

SELECT * FROM student
ORDER BY city DESC LIMIT 4;


-- Agregate functions
SELECT MAX(marks) FROM student;

SELECT SUM(marks) FROM student;

SELECT AVG(marks) FROM student;

-- Group By Clause
-- Count number of students in each city
SELECT city,count(name)
FROM student
GROUP BY city;

SELECT city,AVG(marks)
FROM student
GROUP BY city
ORDER BY AVG(marks) ASC;


SELECT city
FROM student
GROUP BY city;

SELECT grade,count(name)
FROM student
GROUP BY grade
ORDER BY grade ASC;


-- Having clause
SELECT city,AVG(marks) AS average
FROM student
GROUP BY city
HAVING AVG(marks)>=70;

/*WHERE → filters rows
HAVING → filters groups*/

/* give city's student number who get greater than 70 and give those city which have average marks is grater than 70*/

-- first of all, find row where marks greater than 70
-- then grouped it and filter
SELECT city,count(rollno) AS student,AVG(marks) AS average
FROM student
WHERE marks>70
GROUP BY city
HAVING average>70;

-- give city's average marks,where chetan live

SELECT city,AVG(marks) as average
FROM student
WHERE city=(
       SELECT city
       FROM student
       WHERE name='chetan'
    )
GROUP BY city;

-- serial(WHERE->GROUP BY->HAVING->ORDER BY)
-- create group  by city who get A grade and those city's maximum marks grater than 93.then sort in desending order
SELECT city
FROM student
WHERE grade="A"
GROUP BY city
HAVING MAX(marks)>93
ORDER BY city DESC;




-- Table related quieres
-- UPDATE
SET SQL_SAFE_UPDATES =0;-- set safe mode false
UPDATE student
SET grade='O'
WHERE grade="A";

SELECT * FROM student;

UPDATE student
SET marks=80
WHERE marks=82;
SELECT * FROM student;

-- update all marks by 1
UPDATE student
SET marks=marks+1;

SELECT * FROM student;

-- Delete
DELETE FROM student
WHERE marks=97;

SELECT * FROM student;



-- Foreign key
CREATE TABLE dept(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL

);

CREATE TABLE IF NOT EXISTS teacher(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL ,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(id)

);
DROP TABLE if exists teacher;

-- Cascading for FK

CREATE TABLE IF NOT EXISTS teacher(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL ,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE

);

INSERT INTO dept(id,name)
VALUES
(101,"CSE"),
(111,"EEE");

SELECT * FROM dept;

INSERT INTO teacher(id, name, dept_id) VALUES
(501,"Tarun",101),
(502,"Tarit",111);

SELECT * FROM teacher;

 UPDATE dept
 SET id=102
 WHERE id=111;

SELECT * FROM dept;
-- auto change on child table for cascading
SELECT * FROM teacher;


-- ALTER command

USE collage;
-- drop column
ALTER TABLE student
DROP COLUMN age;
-- change column name
ALTER TABLE student
CHANGE  id rollno INT;
-- add column
ALTER TABLE student
ADD COLUMN marks INT NOT NULL;

ALTER TABLE student
ADD COLUMN grade VARCHAR(1);

ALTER TABLE student
ADD city VARCHAR(50);

-- modify column
ALTER TABLE student
MODIFY name CHAR(15) NOT NULL ;

-- rename table
ALTER TABLE student
RENAME TO studentTable;

ALTER TABLE studentTable
RENAME TO student;

-- delete all data of a table
TRUNCATE TABLE student;
SELECT * FROM student;



-- Practice question
-- 1.change the name of column "name" to "full_name"
ALTER TABLE student
CHANGE COLUMN name full_name VARCHAR(15) NOT NULL ;

-- 2.delete all the students who scored marks less than 80
DELETE FROM student
WHERE marks<80;
SELECT * FROM student;

-- 3.Delete the column for grades
ALTER TABLE student
DROP COLUMN grade;
SELECT * FROM student;



-- Joins in SQL(Inner,left,right,full join)
CREATE DATABASE university;
USE university;

CREATE TABLE student(
    id INT PRIMARY KEY ,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE course(
    id INT PRIMARY KEY ,
    name VARCHAR(50) NOT NULL
);

INSERT INTO student(id,name)VALUES
(101,"adam"),
(102,"bob"),
(103,"casey");

INSERT INTO course(id,name)VALUES
(102,"english"),
(105,"math"),
(103,"science"),
(107,"computer science");

SELECT * FROM student;
SELECT * FROM course;

-- Inner join
SELECT *
FROM student
INNER JOIN course
ON student.id=course.id;

-- using alias
SELECT *
FROM student as s
INNER JOIN course as c
ON s.id=c.id;

-- Left join
SELECT *
FROM student
LEFT JOIN course
ON student.id=course.id;

-- Right join
SELECT *
FROM student
RIGHT JOIN course
ON student.id=course.id;

-- full join
SELECT *
FROM student
LEFT JOIN course
ON student.id=course.id
UNION
SELECT *
FROM student
RIGHT JOIN course
ON student.id=course.id;

-- left exclusive join
SELECT *
FROM student as s
LEFT JOIN course as c
ON s.id=c.id
WHERE c.id IS NULL;

-- right exclusive join
SELECT *
FROM student
RIGHT JOIN course
ON student.id=course.id
WHERE student.id IS NULL:

-- full exclusive join
SELECT *
FROM student as s
LEFT JOIN course as c
ON s.id=c.id
WHERE c.id IS NULL
UNION
SELECT *
FROM student
RIGHT JOIN course
ON student.id=course.id
WHERE student.id IS NULL;


-- self join
CREATE TABLE employee(
    id INT PRIMARY KEY ,
    name VARCHAR(50) NOT NULL ,
    manager_id INT
);

INSERT INTO employee(id,name,manager_id) VALUES
(101,"adam",103),
(102,"bob",104),
(103,"casey",null),
(104,"donald",103);

SELECT * FROM employee;

-- print employee name and his maneger name
SELECT a.name as manager_name,b.name
FROM employee a
JOIN employee as  b
ON a.id=b.manager_id;



-- UNION
SELECT name FROM employee
UNION
SELECT name FROM employee;

-- allow duplicate
SELECT name FROM employee
UNION ALL
SELECT name FROM employee;

-- SQL sub queries
-- question with WHERE: Get names of all students who scored more than class average
USE collage;
SELECT * FROM student;
SELECT full_name
FROM student
WHERE marks>(
         SELECT AVG(marks)
         FROM student
    );

-- question:find the names of all students with even roll numbers.
SELECT full_name,rollno
FROM student
WHERE rollno%2=0;


-- question with FROM:Find the max marks from the students of Delhi
SELECT MAX(marks)
FROM  (SELECT * FROM student
WHERE city='Delhi') AS temp;

-- easy way
SELECT MAX(marks) FROM student
WHERE city='Delhi';





-- MySQL Views
CREATE VIEW view1 AS
SELECT rollno,full_name,marks FROM student;

SELECT * FROM view1;

DROP VIEW view1;















