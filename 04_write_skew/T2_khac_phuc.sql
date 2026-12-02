use Northwind
go
declare @dem int
begin tran
select @dem = count(*) from Products p with (updlock, holdlock) join Categories c on p.CategoryID = c.CategoryID
where c.CategoryName = 'Hang theo mua' and p.Discontinued = 0
print @dem
waitfor delay '00:00:10'
if @dem >= 2
    update Products set Discontinued = 1 where ProductName = 'Mut Tet'
commit tran

select ProductName, Discontinued from Products where ProductName in ('Banh trung thu', 'Mut Tet')
