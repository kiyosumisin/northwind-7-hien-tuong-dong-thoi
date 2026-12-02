use Northwind
go
-- chay o cua so thu 3 trong luc T2 dang bi treo
exec sp_who2
select request_session_id, resource_type, request_mode, request_status
from sys.dm_tran_locks
where resource_database_id = db_id('Northwind') and resource_type = 'KEY'
