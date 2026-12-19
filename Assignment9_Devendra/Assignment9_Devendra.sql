create table Employees3(
EmpID int primary key,
Name Varchar(50),
DateOfBirth date,
JoinDate date);
insert into Employees3(EmpID, Name, DateOfBirth, JoinDate) values
(1, 'Alice Johnson', '1985-05-20', '2010-06-15');
insert into Employees3(EmpID, Name, DateOfBirth, JoinDate) values
(2, 'Bob Smith', '1998-08-10', '2015-09-01'),
(3, 'Charlie Brown', '1988-03-25', '2012-11-12'),
(4, 'Diana Prince', '1992-01-30', '2017-07-08'),
(5, 'Eve Adams', '1987-12-05', '2013-03-20');
select*from Employees3;
select CURRENT_TIMESTAMP as DateTime;
select Name, datediff(year, DateOfBirth, GETDATE()) as Age from Employees3;
select name, DATEDIFF(year, JoinDate, Getdate()) as YearsExperience from Employees3;
select name, year(DateOfBirth) as BirthYear, month(DateOfBirth) as BirthMonth, day(DateOfBirth) as BirthDate
from Employees3;
select Name from Employees3 where month(DateOfBirth) = 8;
select Name from employees3 where DATEFROMPARTS(year(getdate()), month(DateOfBirth), day(DateOfBirth))
between getdate() and dateadd(day, 30, getdate());