use Northwind
go
update Products set UnitPrice = 20 where ProductID = 2
go

set transaction isolation level repeatable read
begin tran
select ProductName, UnitPrice from Products where ProductID = 2
waitfor delay '00:00:10'
select ProductName, UnitPrice from Products where ProductID = 2
commit tran
