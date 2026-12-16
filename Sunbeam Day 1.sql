CREATE DATABASE college_db;

USE  college_db;

SELECT DATABASE();

CREATE TABLE  students(
std_id INT PRIMARY KEY,
name VARCHAR(50),
 age INT,
 email VARCHAR(100),
 branch  VARCHAR(30),
 city VARCHAR(30),
 marks INT
);

INSERT INTO students(std_id, name, age, email, branch, city, marks) VALUES (101, 'Aditi', 20, 'aditi01@gmail.com' ,'AIDS', 'Sangli', 85);
INSERT INTO students(std_id, name, age, email, branch, city, marks) VALUES (102, 'Rahul', 21, 'rahul02@gmail.com' ,'CSE', 'Pune', 76);
INSERT INTO students(std_id, name, age, email, branch, city, marks) VALUES (103, 'Priya', 20, 'priya03@gmail.com' ,'AIDS', 'Kolhapur', 92);
INSERT INTO students(std_id, name, age, email, branch, city, marks) VALUES (104, 'Rohan', 22, 'rohan04@gmail.com' ,'ENTC', 'Mumbai', 68);
INSERT INTO students(std_id, name, age, email, branch, city, marks) VALUES (105, 'Sneha', 21, 'sneha05@gmail.com' ,'CSE', 'Sangli', 88);

SELECT * FROM students;

SELECT name, marks FROM students;

SELECT * FROM students WHERE branch = "AIDS" ;

SELECT * FROM students WHERE marks >80;

SELECT * FROM students WHERE age = 20;

SELECT * FROM students WHERE city = 'sangli';

UPDATE students 
SET marks = 90
WHERE std_id = 104;

SELECT * FROM students;

SELECT * FROM students ORDER BY  marks DESC;

SELECT MAX(marks) FROM students;

SELECT AVG(marks) FROM students;

SELECT COUNT(*) FROM students;

SELECT name FROM students WHERE name  LIKE 'S%';

SELECT marks FROM students WHERE 75<=marks and marks <= 90;

SELECT DISTINCT marks FROM students  ORDER BY marks DESC LIMIT 1 OFFSET 1;

SELECT name FROM students WHERE name LIKE 'A%';

SELECT name FROM  students WHERE name LIKE '%I';

SELECT name FROM students WHERE name LIKE '%h%';

SELECT email FROM students WHERE email LIKE '%01%';

SELECT name FROM students ORDER BY name ASC;

SELECT marks FROM students ORDER BY marks DESC;

SELECT name FROM students ORDER BY marks DESC LIMIT 3;

SELECT name, marks FROM students WHERE marks = (SELECT MIN(marks) FROM students);

SELECT AVG(marks) FROM students;

SELECT SUM(marks) FROM students;

SELECT COUNT(*) FROM students WHERE branch = 'AIDS' ;

SELECT name, marks FROM studentS ORDER BY marks DESC LIMIT 1 OFFSET 2; 

SELECT branch , COUNT(*) AS std_count FROM students GROUP BY branch;

SELECT branch , MAX(marks) AS max_marks FROM students GROUP BY branch;

SELECT branch , COUNT(*) AS std_count FROM students GROUP BY branch HAVING std_count > 1;

SELECT branch , AVG(marks) AS avg_mark FROM students GROUP BY branch HAVING avg_mark > 80;

SELECT @@SQL_SAFE_UPDATES;

UPDATE students
SET city = 'Mumbai'
WHERE city = 'Sangli';

SELECT name , city FROM students;

DELETE FROM students  WHERE marks <40 ;

SELECT name , marks FROM students ORDER BY marks DESC LIMIT 1 OFFSET 1;

SELECT branch,  AVG(marks) AS avg_mark FROM students GROUP BY branch ORDER BY avg_mark DESC LIMIT 1; 


