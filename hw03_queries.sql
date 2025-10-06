
-- goit-rdb-hw-03 — DQL commands (MySQL)
-- Run after importing CSVs into `products` and `shippers`.

/* =========================
   Task 1 (2 commands)
   ========================= */
-- 1a) Вибрати всі стовпчики з таблиці products
SELECT * FROM products;

-- 1b) Вибрати тільки name, phone з таблиці shippers
SELECT name, phone
FROM shippers;

/* =========================
   Task 2
   ========================= */
-- Середнє, максимальне та мінімальне значення price у products
SELECT
  AVG(price) AS avg_price,
  MAX(price) AS max_price,
  MIN(price) AS min_price
FROM products;

/* =========================
   Task 3
   ========================= */
-- Унікальні пари (category_id, price) зі спадним сортуванням по price і лише 10 рядків
SELECT DISTINCT category_id, price
FROM products
ORDER BY price DESC
LIMIT 10;

/* =========================
   Task 4
   ========================= */
-- Кількість продуктів з ціною в межах [20, 100]
SELECT COUNT(*) AS cnt_in_range_20_100
FROM products
WHERE price BETWEEN 20 AND 100;

/* =========================
   Task 5
   ========================= */
-- Кількість продуктів і середня ціна у кожного постачальника (supplier_id)
SELECT
  supplier_id,
  COUNT(*) AS product_count,
  AVG(price) AS avg_price
FROM products
GROUP BY supplier_id
ORDER BY supplier_id;
