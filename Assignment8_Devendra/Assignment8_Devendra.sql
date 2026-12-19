create table Products1(
ProductID int primary key,
ProductName varchar(50),
Price decimal (10,2),
QuantitySold int,
Category varchar(50));
insert into Products1(ProductID, ProductName, Price, QuantitySold, Category) values
(1, 'Laptop', 800.00, 5, 'Electronics'),
(2, 'Smartphone', 600.00, 10, 'Electronics'),
(3, 'Desk Chair', 120.00, 15, 'Furniture'),
(4, 'Table', 200.00, 8, 'Furniture'),
(5, 'Notebook', 5.00, 50, 'Stationery'),
(6, 'Pen', 2.00, 50, 'Stationery');
select*from Products1;
select*from Products1 where Price>(select avg(Price) from Products1);
select ProductName, Price from Products1 where Price>=(select max(Price) from Products1); 
select top 1 ProductName, Price from Products1 order by Price desc;
select distinct Category, (select count(ProductName) from Products1 P2 where P2.Category=P1.Category)
as ProductCount from Products1 P1;
select Category, count(ProductName) as ProductCount from Products1 group by Category;
create view ElectronicsView as select*from Products1 where Category = 'Electronics';