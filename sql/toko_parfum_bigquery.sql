-- ============================================================
-- Bootcamp Data Analyst Batch 8 (Karirnex)
-- SQL di Google BigQuery
-- Dataset : toko_parfum
-- Tabel   : orders (10.000 order, data fiktif penjualan parfum 2025)
-- ============================================================


-- ------------------------------------------------------------
-- A. LATIHAN DASAR
-- ------------------------------------------------------------

-- 1. Ambil order_id dan sales_date, urutkan dari tanggal terlama (Januari),
--    tampilkan 20 baris saja
SELECT order_id, sales_date
FROM toko_parfum.orders
ORDER BY sales_date ASC
LIMIT 20;


-- 2. Ambil semua kolom dari tabel orders
SELECT *
FROM toko_parfum.orders;


-- 3. Ambil semua kolom dari order yang berstatus Selesai
SELECT *
FROM toko_parfum.orders
WHERE status = 'Selesai';


-- 4. Ambil semua kolom dari order parfum untuk pria
SELECT *
FROM toko_parfum.orders
WHERE gender = 'Pria';


-- 5. Urutkan order berdasarkan nama produk sesuai abjad
SELECT *
FROM toko_parfum.orders
ORDER BY product_name ASC;


-- 6. Parfum pria dengan harga termahal, tampilkan 20 baris pertama
SELECT *
FROM toko_parfum.orders
WHERE gender = 'Pria'
ORDER BY price DESC
LIMIT 20;


-- ------------------------------------------------------------
-- B. AGREGASI
-- ------------------------------------------------------------

-- 7. Total dan rata-rata penjualan toko parfum
SELECT
  SUM(total_sales) AS jumlah_penjualan,
  AVG(total_sales) AS rerata_penjualan
FROM toko_parfum.orders;


-- 8. Total penjualan berdasarkan nama produk
SELECT
  product_name,
  SUM(total_sales) AS jumlah_penjualan
FROM toko_parfum.orders
GROUP BY product_name;


-- 9. Lima produk dengan total penjualan tertinggi (status Selesai)
SELECT
  product_name,
  SUM(total_sales) AS jumlah_penjualan
FROM toko_parfum.orders
WHERE status = 'Selesai'
GROUP BY product_name
ORDER BY jumlah_penjualan DESC
LIMIT 5;


-- 10. Produk yang total penjualannya melebihi rata-rata total penjualan per produk
--     (status Selesai). Rata-rata dihitung lewat subquery supaya yang
--     dibandingkan adalah rerata antar produk, bukan rerata per baris.
SELECT
  product_name,
  SUM(total_sales) AS jumlah_penjualan
FROM toko_parfum.orders
WHERE status = 'Selesai'
GROUP BY product_name
HAVING jumlah_penjualan > (
  SELECT AVG(jumlah_per_produk)
  FROM (
    SELECT SUM(total_sales) AS jumlah_per_produk
    FROM toko_parfum.orders
    WHERE status = 'Selesai'
    GROUP BY product_name
  )
);

-- Referensi: rata-rata nilai penjualan per transaksi
SELECT AVG(total_sales) AS rerata
FROM toko_parfum.orders;


-- 11. Produk Dior dengan harga di atas Rp1.000.000
SELECT DISTINCT product_name, brand, price
FROM toko_parfum.orders
WHERE brand = 'Dior'
  AND price > 1000000;


-- ------------------------------------------------------------
-- C. LATIHAN (SOAL 1-10)
-- ------------------------------------------------------------

-- Soal 1: Produk unik yang namanya mengandung "Sauvage"
SELECT DISTINCT product_name, brand
FROM toko_parfum.orders
WHERE product_name LIKE '%Sauvage%'
ORDER BY product_name;


-- Soal 2: Jumlah transaksi untuk 3 brand (Dior, Chanel, Lattafa)
SELECT
  brand,
  COUNT(*) AS jumlah_transaksi
FROM toko_parfum.orders
WHERE brand IN ('Dior', 'Chanel', 'Lattafa')
GROUP BY brand
ORDER BY jumlah_transaksi DESC;


-- Soal 3: Jumlah transaksi per bulan
SELECT
  EXTRACT(MONTH FROM sales_date) AS bulan,
  COUNT(*) AS jumlah_transaksi
FROM toko_parfum.orders
GROUP BY EXTRACT(MONTH FROM sales_date)
ORDER BY bulan;


-- Soal 4: 10 transaksi dengan pembelian (quantity) terbanyak
SELECT *
FROM toko_parfum.orders
ORDER BY quantity DESC, total_sales DESC
LIMIT 10;


-- Soal 5: Jumlah transaksi bernilai Rp1.000.000 - Rp2.000.000
SELECT COUNT(*) AS jumlah_transaksi
FROM toko_parfum.orders
WHERE total_sales BETWEEN 1000000 AND 2000000;


-- Soal 6: Rata-rata nilai transaksi per channel
SELECT
  channel,
  ROUND(AVG(total_sales), 0) AS rerata
FROM toko_parfum.orders
GROUP BY channel
ORDER BY rerata DESC;


-- Soal 7: Jenis wangi dengan lebih dari 500 transaksi
SELECT
  jenis_wangi,
  COUNT(*) AS jumlah_transaksi
FROM toko_parfum.orders
GROUP BY jenis_wangi
HAVING COUNT(*) > 500
ORDER BY jumlah_transaksi DESC;


-- Soal 8: Persentase transaksi berstatus Selesai
SELECT
  ROUND((COUNTIF(status = 'Selesai') / COUNT(*)) * 100, 2) AS persen_selesai
FROM toko_parfum.orders;


-- Soal 9: 5 brand terlaris untuk parfum wanita (minimal 100 transaksi)
SELECT
  brand,
  SUM(total_sales) AS jumlah_penjualan
FROM toko_parfum.orders
WHERE gender = 'Wanita'
GROUP BY brand
HAVING COUNT(*) >= 100
ORDER BY jumlah_penjualan DESC
LIMIT 5;


-- Soal 10: Konsentrasi parfum dengan rata-rata harga di atas Rp500.000
SELECT
  konsentrasi,
  ROUND(AVG(price), 0) AS rerata_harga
FROM toko_parfum.orders
GROUP BY konsentrasi
HAVING AVG(price) > 500000
ORDER BY rerata_harga DESC;
