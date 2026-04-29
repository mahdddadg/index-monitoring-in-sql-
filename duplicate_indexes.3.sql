

----(3) monitoring duplicate indexes -- 
select 


idx.name indexname,
idx.type_desc as indextype ,
tbl.name as tablename ,
col.name as columnname ,
count(*) over (partition by tbl.name , col.name ) columncount


from sys.indexes as idx
inner join sys.tables as tbl on idx.object_id = tbl.object_id 

inner join sys.index_columns as ic on idx.object_id = ic.object_id and idx.index_id = ic.index_id 
inner join sys.columns as col on ic.object_id = col.object_id and col.column_id = ic.column_id 


order by columncount desc