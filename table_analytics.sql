CREATE TABLE kimia_farma.table_analytics AS
SELECT
  t.transaction_id,
  t.date,
  t.branch_id,
  c.branch_name,
  c.kota,
  c.provinsi,
  c.rating AS rating_cabang,
  t.customer_name,
  t.product_id,
  p.product_name,
  t.price AS actual_price,
  t.discount_percentage,

-- Presentase Gross Laba --
CASE
  WHEN t.price <= 50000 THEN 0.10
  WHEN t.price > 50000 AND t.price <= 100000 THEN 0.15
  WHEN t.price > 100000 AND t.price <= 300000 THEN 0.20
  WHEN t.price > 300000 AND t.price <= 500000 THEN 0.25
  WHEN t.price > 500000 THEN 0.30
END AS presentase_gross_laba

-- Nett Sales = harga setelah diskon --
(t.price - (t.price * t.discount_percentage / 100)) AS nett_sales,

-- Nett Profit = nett_sales * persentase_gross_laba
((t.price - (t.price * t.discount_percentage / 100)) *
 CASE
  WHEN t.price <= 50000 THEN 0.10
  WHEN t.price > 50000 AND t.price <= 100000 THEN 0.15
  WHEN t.price > 100000 AND t.price <= 300000 THEN 0.20
  WHEN t.price > 300000 AND t.price <= 500000 THEN 0.25
  WHEN t.price > 500000 THEN 0.30
END) AS nett_profit,

-- Rating Transaksi --
t.rating AS rating_transaksi

FROM 'kimia_farma.kf_final_transaction' t
LEFT JOIN 'kimia_farma.kf_product'p
  ON t.product_id = p.product_id
LEFT JOIN 'kimia_farma.kf_kantor_cabang' c
  ON t.branch_id = c.branch_id;