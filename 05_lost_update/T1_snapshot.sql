use Northwind
go
update Products set UnitsInStock = 100 where ProductID = 1
go

set transaction isolation level snapshot
declare @ton int
begin tran
select @ton = UnitsInStock from Products where ProductID = 1
waitfor delay '00:00:10'
update Products set UnitsInStock = @ton - 30 where ProductID = 1
commit tran
go
select ProductName, UnitsInStock from Products where ProductID = 1
