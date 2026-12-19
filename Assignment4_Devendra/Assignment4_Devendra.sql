create table Employees(
 EmpID int primary key, 
Name varchar(50),
 Department varchar(50), 
Salay Decimal(10,2)); 
insert into Employees values
 (1, 'John Doe', 'HR', 50000),
 (2, 'Jane Smith', 'IT', 60000),
 (3, 'Alice Johnson', 'Finance', 55000),
 (4, 'Bob Brown', 'HR', 45000),
 (5, 'Charlie White', 'IT', 65000);
create table Departments(
DeptID int primary key,
DeptName varchar(50),
Location varchar(50));
insert into Departments values
(101, 'Sales', 'New York');
Select*from Employees;
select distinct Department from Employees;
select*from Employees where salay>55000;
