use Northwind
go
update Products set UnitPrice = 20 where ProductID = 1
go

begin tran
update Products set UnitPrice = 30 where ProductID = 1
waitfor delay '00:00:10'
rollback tran
