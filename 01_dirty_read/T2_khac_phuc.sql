use Northwind
go
set transaction isolation level read committed
select ProductName, UnitsInStock from Products where ProductID = 1
