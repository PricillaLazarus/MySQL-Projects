Use CompanyDB;
create table Employee(Emp_ID Int Primary key,Emp_Name varchar(50) Not null, 
Salary Decimal (10,2) check(salary > 0),
Age int check(age >= 18),
Department varchar(30) Default 'Not Assigned',
City varchar(30),
Joining_Date date);

Insert into Employee(Emp_Id,Emp_name,Salary,age,City,Joining_date) values
(1,"Pricilla",90000,29,"Vellore",'2025-11-19'),
(2,"Andrews",95000,26,"madurai",'2024-04-28'),
(3,"Kavya",85000,30,"chennai",'2026-06-04'),
(4,"Glory",75000,23,"vellore",'2025-12-25'),
(5,"Priya",80000,24,"bangalore",'2024-12-07');

Update Employee set salary = 88000 where Emp_ID =4;
Delete from Employee where Emp_ID = 3;
Select * from Employee;
Select * from Employee where salary > 30000;
update employee set Department = "IT" where Emp_ID =1;
update employee set City= "chennai" where Emp_ID = 1;
Select * from Employee where department = "IT" and city ="chennai";
Select * from Employee order by salary desc;
select count(Department) from Employee;
select min(salary) from Employee;
select Max(salary) from Employee;
Select department,Salary from Employee where salary > 88250;
Select department,salary from Employee where salary >=85000;