create table Orders(
OrderID int primary key,
CustomerName Varchar(50),
ProductCategory varchar(50),
Quantity int,
TotalPrice Decimal(10,2),
OrderDate Date);
insert into Orders (OrderID, CustomerName, ProductCategory, Quantity, TotalPrice, OrderDate) values
(1, 'Alice', 'Electronics', 2, 1600.00, '2024-11-01'),
(2, 'Bob', 'Furniture', 1, 300.00, '2024-11-02'),
(3, 'Charlie', 'Electronics', 1, 800.00, '2024-11-03'),
(4, 'Diana', 'Stationery', 10, 50.00, '2024-11-04'),
(5, 'Eve', 'Electronics', 3, 2400.00, '2024-11-05'),
(6, 'Frank', 'Stationery', 20, 100.00, '2024-11-06');
select*from Orders;
select ProductCategory, sum(Quantity) as TotalQuantity from Orders Group by ProductCategory;
select ProductCategory, sum(Quantity) as TotalQuantity from Orders Group by ProductCategory
having sum(Quantity)>10;
select ProductCategory from(select ProductCategory, sum(Quantity) as TotalQuantitiy from Orders
group by ProductCategory) as T where TotalQuantitiy>10;
select ProductCategory, avg(TotalPrice) as AvgPrice from Orders group by ProductCategory;
select ProductCategory from (select ProductCategory, avg(TotalPrice) as AvgPrice from Orders
group by ProductCategory) as T where AvgPrice<1000;
select *, case when
TotalPrice>1000 then 'High Value'
else 'Low Value' end as ValueCategory from orders;