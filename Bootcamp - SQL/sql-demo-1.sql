-- Mengambil seluruh kolom yang ada di table orders
SELECT
  *
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;

-- Mengambil parsial (sebagian) kolom yang ada di table orders
SELECT
  order_id, user_id, status, num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 10;  -- mengambil sejumlah kolom yang dibutuhkan untuk eksplorasi

SELECT
  id,
  gender,
  country,
  created_at
FROM bigquery-public-data.thelook_ecommerce.users
LIMIT 25;

-- Bagaimana jumlah order masuk per bulan?
-- Month (created_order)
-- Numbers of orders

SELECT 
date_trunc(created_at, MONTH) as month_orders, -- Dimension
sum(num_of_item) as total_item_orders -- Measure
FROM bigquery-public-data.thelook_ecommerce.orders
group by month_orders
having sum(num_of_item) > 10000
order by month_orders desc
