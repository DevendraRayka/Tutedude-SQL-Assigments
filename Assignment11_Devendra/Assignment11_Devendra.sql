create table Orders2(
OrderID int primary key,
OrderDate date,
Amount decimal(10,2));
insert into Orders2 (OrderID, OrderDate, Amount) values
(1, '2024-11-01', 250.50),
(2, '2024-11-02', 300.75),
(3, '2024-11-03', 150.25);
select*from Orders2;
select cast(Amount AS char(10)) as AmountText from Orders2;
select format(OrderDate, 'yyyy-MM-dd') as OrderDateText from Orders2;
select cast('2024-11-05' as date) as ConvertedDate;
select year(OrderDate) as OrderYear from Orders2;
select concat(convert(varchar(10),OrderDate,23), ' - $', Amount) as Summary from Orders2;