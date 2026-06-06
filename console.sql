CREATE TABLE sales(
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_int INT,
    sale_date DATE,
    amount INT
);
-- Thêm ngẫu nhiên 50 bản ghi cho bảng sales
INSERT INTO sales (customer_id, product_int, sale_date, amount)
SELECT
    floor(random() * 500 + 1)::INT AS customer_id,               -- Mã khách hàng từ 1 đến 500
    floor(random() * 100 + 1)::INT AS product_int,              -- Mã sản phẩm từ 1 đến 100
    '2026-01-01'::DATE + (random() * 150)::INT AS sale_date,      -- Ngày ngẫu nhiên trong 150 ngày đầu năm 2026
    floor(random() * (1500 - 100 + 1) + 100)::INT AS amount      -- Giá trị amount chạy từ 100 đến 1500
FROM generate_series(1, 50) AS gs;

-- 1
CREATE VIEW CustomerSales AS
SELECT s.customer_id, sum(amount) total_amount
FROM sales s
GROUP BY s.customer_id;

SELECT * FROM CustomerSales;

-- 2
SELECT * FROM CustomerSales
WHERE total_amount > 1000;

-- 3
/*
không update được do chứa GROUP BY : not automatically updatable
*/
UPDATE CustomerSales
SET total_amount = 2000
WHERE  customer_id = 229;

SELECT *
FROM CustomerSales
WHERE customer_id = 229;
