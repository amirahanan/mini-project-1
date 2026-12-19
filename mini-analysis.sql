SELECT
category,
COUNT(id) AS jumlah_produk 
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY category
ORDER BY jumlah_produk DESC

SELECT 
p.category,
SUM(oi.sale_price) AS revenue
FROM bigquery-public-data.thelook_ecommerce.order_items AS oi
JOIN bigquery-public-data.thelook_ecommerce.products AS p
ON oi.product_id = p.id
WHERE 
oi.status NOT IN ('Returned', 'Cancelled')
GROUP BY p.category
ORDER BY revenue DESC
