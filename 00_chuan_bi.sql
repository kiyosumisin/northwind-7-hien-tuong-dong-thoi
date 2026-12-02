-- Chay 1 lan truoc khi lam: bat snapshot va tao du lieu cho bai write skew
use master
go
alter database Northwind set allow_snapshot_isolation on
go

use Northwind
go
insert into Categories(CategoryName) values ('Hang theo mua')
go
declare @cat int
select @cat = CategoryID from Categories where CategoryName = 'Hang theo mua'
insert into Products(ProductName, CategoryID, UnitPrice, UnitsInStock, Discontinued) values ('Banh trung thu', @cat, 25, 50, 0)
insert into Products(ProductName, CategoryID, UnitPrice, UnitsInStock, Discontinued) values ('Mut Tet', @cat, 15, 80, 0)
