Create database collegeDB;
use collegeDB;

Create table Department(
Dept_ID INt,
dept_name varchar(50),
hod_name varchar(50),
location varchar(50));

Create table students(
Student_id INT,
student_name varchar (50),
age int,
gender varchar(10),
city varchar(50),
dept_id int,
marks int,
admission_date Date);


INSERT INTO Department
VALUES
(101, 'Computer Science', 'Arun Kumar', 'Block A'),
(102, 'Information Technology', 'Priya', 'Block B'),
(103, 'Electronics', 'Karthik', 'Block C'),
(104, 'Mechanical', 'Ramesh', 'Block D'),
(105, 'Commerce', 'Divya', 'Block E');

INSERT INTO Students VALUES
(1, 'Arun', 21, 'Male', 'Chennai', 101, 92, '2025-06-10'),
(2, 'Priya', 22, 'Female', 'Bangalore', 102, 85, '2025-06-12'),
(3, 'Kavin', 20, 'Male', 'Chennai', 101, 76, '2025-06-15'),
(4, 'Divya', 21, 'Female', 'Madurai', 103, 89, '2025-06-18'),
(5, 'Rahul', 23, 'Male', 'Coimbatore', 104, 65, '2025-06-20'),
(6, 'Sneha', 20, 'Female', 'Chennai', 102, 95, '2025-06-22'),
(7, 'Vijay', 22, 'Male', 'Salem', 105, 55, '2025-06-25'),
(8, 'Meena', 21, 'Female', 'Bangalore', 103, 82, '2025-06-28'),
(9, 'Ajay', 23, 'Male', 'Madurai', 101, 45, '2025-07-01'),
(10, 'Nisha', 20, 'Female', 'Chennai', 105, 88, '2025-07-05');

Select * from Students;
Select student_name,city, marks from Students;
Select distinct city from students;
Select * from Students where marks > 80;
Select * from students where marks > 60 and 90;
select * from students where city IN('chennai', 'bangalore');
 Select * from Students where Student_name like'A%';
 SELECT * FROM Students WHERE student_name LIKE '%i%';#
 SELECT * FROM Students ORDER BY Marks DESC;
 SELECT COUNT(*)  FROM Students;
Select Avg(marks) from Students as result;
Select Min(marks) from students as result;
Select max(marks) from Students as result;
Select City, count(*) as results from students group by CIty;
SELECT Dept_ID, COUNT(*) FROM Students GROUP BY Dept_ID HAVING COUNT(*) > 1;

SELECT UPPER(Student_Name) FROM Students;

SELECT s.Student_Name, d.Dept_Name FROM Students s INNER JOIN Department d
ON s.Dept_ID = d.Dept_ID;
SELECT d.dept_ID,s.Student_Name, d.Dept_Name FROM Students s Left JOIN Department d
ON s.Dept_ID = d.Dept_ID;

Select student_Name As Std_Name from Students;
Select marks As Total_Marks from Students;
