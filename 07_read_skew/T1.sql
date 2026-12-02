use Northwind
go
update [Order Details] set Quantity = 12 where OrderID = 10248 and ProductID = 11
update [Order Details] set Quantity = 5 where OrderID = 10248 and ProductID = 72
go

set transaction isolation level read committed
begin tran
select ProductID, Quantity from [Order Details] where OrderID = 10248 and ProductID = 11
waitfor delay '00:00:10'
select ProductID, Quantity from [Order Details] where OrderID = 10248 and ProductID = 72
commit tran
