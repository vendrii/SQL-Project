-- Merubah status dalam bahasa inggris menjadi bahasa indonesia
select 
order_id,
status as status_name_en,
case
  when status = 'Complete' then 'Selesai'
  when status = 'Cancelled' then 'Dibatalkan'
  when status = 'Processing' then 'Dalam Proses'
  when status = 'Returned' then 'Dikembalikan'
  when status = 'Shipped' then 'Dikembalikan'
else 'Lainnya'
end as status_name_lc
from bigquery-public-data.thelook_ecommerce.orders 
limit 10



-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan else mengembalikan nilai asli
select 
order_id,
status as status_name_en,
case
  when status = 'Complete' then 'Selesai'
  when status = 'Cancelled' then 'Dibatalkan'
  when status = 'Processing' then 'Dalam Proses'
else status
end as status_name_lc
from bigquery-public-data.thelook_ecommerce.orders 
where status not in ('Complete','Cancelled','Processing')

-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan else mengembalikan nilai asli
select 
order_id,
status as status_name_en,
case
  when status = 'Complete' then 'Selesai'
  when status = 'Cancelled' then 'Dibatalkan'
  when status = 'Processing' then 'Dalam Proses'
else cast(order_id as string)
end as status_name_lc
from bigquery-public-data.thelook_ecommerce.orders 
where status not in ('Complete','Cancelled','Processing')



-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan kondisi tambahan
select 
order_id,
status as status_name_en,
case
  when status = 'Complete' or status = 'Processing' then 'Selesai'
  when status = 'Cancelled' or status = 'Shipped' then 'Dibatalkan'
  when status = 'Processing' then 'Dalam Proses'
else status
end as status_name_lc
from bigquery-public-data.thelook_ecommerce.orders 
-- where status not in ('Complete','Cancelled','Processing')


-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan kondisi tambahan yang mana prioritaskan processing di flag sebagai dalam proses
select 
order_id,
status as status_name_en,
case
  when status = 'Processing' then 'Dalam Proses'
  when status = 'Complete' or status = 'Processing' then 'Selesai'
  when status = 'Cancelled' or status = 'Shipped' then 'Dibatalkan'
  when status = 'Complete' and created_at >= '2026-01-01' and gender = 'M' then 'Order Pilihan Top'
else status
end as status_name_lc,
created_at
from bigquery-public-data.thelook_ecommerce.orders 
-- where status not in ('Complete','Cancelled','Processing')



-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan kondisi tambahan yang mana logic yang harus BENAR dalam posisinya
select 
order_id,
status as status_name_en,
case
  when status = 'Complete' and created_at >= '2026-01-01' and created_at < '2026-02-01' and gender = 'M' then 'Order Pilihan Top'
  when status = 'Complete' or status = 'Processing' then 'Selesai'
  when status = 'Cancelled' or status = 'Shipped' then 'Dibatalkan'
  when status = 'Processing' then 'Dalam Proses'
else status
end as status_name_lc,
created_at
from bigquery-public-data.thelook_ecommerce.orders 
-- where status not in ('Complete','Cancelled','Processing')



-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan kondisi tambahan yang mana logic yang harus BENAR dalam posisinya
select 
order_id,
status as status_name_en,
case
  when num_of_item <= 4 and status in ('Complete','Shipped') then 'Order Selesai <= 4'
else status
end as status_name_lc,
num_of_item
from bigquery-public-data.thelook_ecommerce.orders 
-- where status not in ('Complete','Cancelled','Processing')

-- Merubah status dalam bahasa inggris menjadi bahasa indonesia dengan kondisi tambahan yang mana else tidak disebutkan
select 
order_id,
status as status_name_en,
case
  when num_of_item <= 4 and status in ('Complete','Shipped') then 'Order Selesai <= 4'
end as status_name_lc,
num_of_item
from bigquery-public-data.thelook_ecommerce.orders 
-- where status not in ('Complete','Cancelled','Processing')






-- Bekerja dengan Join (mengambil seluruh kolom)
select 
* 
from bigquery-public-data.thelook_ecommerce.orders as o
inner join bigquery-public-data.thelook_ecommerce.users as u on o.user_id = u.id

-- Bekerja dengan Join (mengambil secara parsial kolom)
select 
o.order_id,
u.first_name
from bigquery-public-data.thelook_ecommerce.orders as o
inner join bigquery-public-data.thelook_ecommerce.users as u on o.user_id = u.id
