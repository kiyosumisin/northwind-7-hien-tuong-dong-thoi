use Northwind
go
update Products set UnitsInStock = 100 where ProductID = 1
go

begin tran
update Products set UnitsInStock = UnitsInStock + 100 where ProductID = 1
waitfor delay '00:00:10'
rollback tran

select ProductName, UnitsInStock from Products where ProductID = 1
