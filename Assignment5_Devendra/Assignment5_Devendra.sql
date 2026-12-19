create table Products(
ProductID int primary key,
ProductName varchar(50),
Category varchar(50),
Price decimal(10,2),
Stock int);
insert into Products (ProductID, ProductName, Category, Price, Stock) values
(1, 'Laptop', 'Electronics', 800.00, 50),
(2, 'Smartphone', 'Electronics', 600.00, 30),
(3, 'Desk Chair', 'Furniture', 120.00, 100),
(4, 'Table', 'Furniture', 200.00, 20),
(5, 'Notebook', 'Stationery', 5.00, 500),
(6, 'Pen', 'Stationery', 2.00, 1000);
select ProductName from products where Category in('Electronics', 'Furniture');
select * from products where Price between 100 and 800;
select * from products where Stock between 50 and 500;
Select*from Products where ProductName like '%Pen%';
Select*from Products where ProductName like '%S%';
select * from Products where Category in('Stationery', 'Furniture') and Price between 100 and 300;
select*from Products where Price between 1 and 10 and ProductName like'%o%';