--- ( 5 ) data fragmentation --- 
select 

tbl.name as table_name ,
idx.name as index_name ,
s.avg_fragmentation_in_percent as fragmentaion_percent ,
s.page_count as page_count 


from sys.dm_db_index_physical_stats(db_id(), null , null , null , 'limited') as s



inner join sys.tables as tbl
on s.object_id = tbl.object_id 

inner join sys.indexes as idx
on s.object_id = idx.object_id 
and idx.index_id = s.index_id 

order by s.avg_fragmentation_in_percent  desc