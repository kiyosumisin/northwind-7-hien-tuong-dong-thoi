use Northwind
go
begin tran
update [Order Details] set Quantity = Quantity - 5 where OrderID = 10248 and ProductID = 11
update [Order Details] set Quantity = Quantity + 5 where OrderID = 10248 and ProductID = 72
commit tran
select ProductID, Quantity from [Order Details] where OrderID = 10248 and ProductID in (11, 72)
