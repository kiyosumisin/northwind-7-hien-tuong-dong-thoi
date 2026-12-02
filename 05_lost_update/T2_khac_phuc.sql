use Northwind
go
declare @ton int
begin tran
select @ton = UnitsInStock from Products with (updlock) where ProductID = 1
waitfor delay '00:00:10'
update Products set UnitsInStock = @ton - 20 where ProductID = 1
commit tran
go
select ProductName, UnitsInStock from Products where ProductID = 1
