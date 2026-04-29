
-- (4) monitoring index updates ---

select

s.name as staticname ,
t.name as tablename ,
schema_name(t.schema_id) as schemaname ,
sp.last_updated as lastupdate ,
datediff(day,sp.last_updated , GETDATE()) as lastdayupdate ,
sp.rows as 'rows' ,
sp.modification_counter as modificaaions 




from sys.stats as s
inner join sys.tables as t
on s.object_id = t.object_id 
cross apply sys.dm_db_stats_properties(s.object_id , s.stats_id ) as sp

order by sp.modification_counter