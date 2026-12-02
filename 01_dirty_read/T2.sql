use Northwind
go
set transaction isolation level read uncommitted
select ProductName, UnitsInStock from Products where ProductID = 1
