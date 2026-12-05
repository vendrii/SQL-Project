select 
order_id
from bigquery-public-data.thelook_ecommerce.orders
where status != 'Cancelled'
and gender = 'F'
limit 10;

-- Cara membutikan 1 filter where bekerja dengan baik
select 
order_id, status, gender
from bigquery-public-data.thelook_ecommerce.orders
where status != 'Cancelled'
and gender = 'F'
limit 10;

-- Cara membutikan 2 filter where bekerja dengan baik
select 
distinct status, gender
from bigquery-public-data.thelook_ecommerce.orders
where status != 'Cancelled'
and gender = 'F'
limit 10;


-- FILTER KONDISI OR (SALAH SATU TERPENUHI)
select 
order_id
from bigquery-public-data.thelook_ecommerce.orders
where status != 'Cancelled'
or gender = 'F'
limit 10;

-- PROOFING 2
select 
order_id, status, gender
from bigquery-public-data.thelook_ecommerce.orders
where status != 'Cancelled'
or gender = 'F';



select 
* 
from bigquery-public-data.thelook_ecommerce.orders 
where num_of_item != 3
and status = 'Completed'
and gender = 'F'
and user_id = 16
limit 10;





-- Cara / tahapan eksplorasi model 1 : ada Value apa saja dalam kolom status 
select distinct status
from bigquery-public-data.thelook_ecommerce.orders
limit 10;



-- Cara / tahapan eksplorasi model 2 : melihat multi kolom yang valuenya unique 
select distinct gender, status, num_of_item
from bigquery-public-data.thelook_ecommerce.orders
where gender = 'M'
limit 10;




-- Teaser Akhir Sesi : contoh penggunaan distinct sama group by ?
-- Total Order / Total Unique Order berdasarkan Bulanan dengan order yang paling terbaru ke yang lama
-- Contoh 1 : Total Order berdasarkan hari / date / tanggal
select 
cast(created_at as date) as date_order,
count(distinct order_id) as total_order
from bigquery-public-data.thelook_ecommerce.orders
group by month_order
order by month_order desc

-- Contoh 2 : final sesuai dengan business question
select 
date_trunc(created_at, month) as month_order,
count(distinct order_id) as total_unique_order
from bigquery-public-data.thelook_ecommerce.orders
group by month_order
order by month_order desc