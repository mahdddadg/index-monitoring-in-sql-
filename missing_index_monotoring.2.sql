
---( 2 ) missing index monitoring ----

select

db.customerid ,
db.firstname,
db.country ,
o.sales


from sales.dbcustomers as db
inner join sales.orders as o
on db.customerid = o.customerid

where country= 'USA'
and sales > 30 


select * from sys.dm_db_missing_index_details


