use Northwind
go
set transaction isolation level read uncommitted
begin tran
update Products set UnitPrice = UnitPrice * 0.9 where ProductID = 1
commit tran
select ProductName, UnitPrice from Products where ProductID = 1
