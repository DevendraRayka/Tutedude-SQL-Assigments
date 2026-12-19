create table Employees1(
EmpID int primary key,
EmpName varchar(50),
DepartmentID int);
insert into Employees1(EmpID, EmpName, DepartmentID) values
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', 103);
insert into Employees1(EmpID, EmpName) values
(4, 'Diana');
insert into Employees1(EmpID, EmpName, DepartmentID) values
(5, 'Eve', 101);
select*from Employees1;
create table Departments1(
DepartmentID int primary key,
DeptName varchar(50),
Location varchar(50));
insert into Departments1(DepartmentID, DeptName, Location) values
(101, 'HR', 'New York'),
(102, 'IT', 'San Francisco'),
(103, 'Finance', 'Chicago'),
(104, 'Sales', 'Baston');
select*from Departments1;
select e.EmpName, d.DeptName from Employees1 e inner join Departments1 d on e.DepartmentID = d.DepartmentID;
select e.EmpName, d.DeptName from Employees1 e left join Departments1 d
on e.DepartmentID = d.DepartmentID;
select e.EmpName, d.DeptName from Employees1 e right join Departments1 d
on e.DepartmentID = d.DepartmentID;
select e.EmpName, d.DeptName from Employees1 e full outer join Departments1 d
on e.DepartmentID = d.DepartmentID;
select e.EmpName, d.DeptName from Employees1 e cross join Departments1 d;
select EmpName as Name from Employees1
union all
select DeptName from Departments1;
select DepartmentID from Employees1
Intersect
select DepartmentID from Departments1;
select DepartmentID from Departments1
except
select DepartmentID from Employees1;