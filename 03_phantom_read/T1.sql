use Northwind
go
delete from Products where ProductName = 'Tra dong chai'
go

set transaction isolation level repeatable read
begin tran
select ProductID, ProductName, UnitsInStock from Products where CategoryID = 1 and UnitsInStock < 20
waitfor delay '00:00:10'
select ProductID, ProductName, UnitsInStock from Products where CategoryID = 1 and UnitsInStock < 20
commit tran
