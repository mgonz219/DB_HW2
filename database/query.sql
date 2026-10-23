--Query1
SELECT
    s.name AS store_name,
    p.name AS product_name,
    a.category,
    i.quantity,
    p.price
FROM inventory i
JOIN store s ON i.store_id = s.store_id
JOIN product p ON i.sku = p.sku
JOIN aisle a
    ON i.store_id = a.store_id
    AND i.aisle_number = a.aisle_number
ORDER BY s.name, a.category;

--Query2
SELECT
    c.first_name,
    c.last_name,
    p.purchase_id,
    p.purchase_date,
    pr.name AS product_name,
    pi.quantity,
    pi.unit_price,
    p.total
FROM purchase p
JOIN customer c
    ON p.customer_id = c.customer_id
JOIN purchase_item pi
    ON p.purchase_id = pi.purchase_id
JOIN product pr
    ON pi.sku = pr.sku
ORDER BY p.purchase_date DESC;

--Query3
SELECT
    s.store_id,
    s.name AS store_name,
    COUNT(p.purchase_id) AS total_purchases,
    COALESCE(SUM(p.total), 0) AS total_revenue
FROM store s
LEFT JOIN purchase p
    ON s.store_id = p.store_id
GROUP BY s.store_id, s.name
ORDER BY total_revenue DESC;