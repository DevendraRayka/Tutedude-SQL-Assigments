create table Employees4(
EmpID int primary key,
Name varchar(50),
Department varchar(50),
Email varchar(50));
insert into Employees4 (EmpID, Name, Department, Email) values
(1, 'Alice Johnson', 'HR', 'alice.johnson@example.com'),
(2, 'Bob Smith', 'IT', 'bob.smith@example.com'),
(3, 'Charlie Brown', 'Finance', 'charlie.brown@example.com'),
(4, 'Diana Prince', 'HR', 'diana.prince@example.com'),
(5, 'Eva Adams', 'IT', 'eve.adams@example.org');
select*from Employees4;
select Name, Email from Employees4 where Email like '%example.com';
select Name from Employees4 where Name like 'A%';
select Name from Employees4 where Name like '%son';
select Name from Employees4 where SUBSTRING(Name,2,1) = 'v';
select Name, Department from Employees4 where Department like '%IT%';
select Name, Department from Employees4 where lower(Department) like '%hr%';