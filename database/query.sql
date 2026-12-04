
-- Query 1: Store Sales Summary

SELECT
    s.store_id,
    s.name AS store_name,
    COUNT(p.purchase_id) AS purchase_count,
    COALESCE(SUM(p.total), 0) AS total_sales
FROM public.store s
LEFT JOIN public.purchase p
    ON s.store_id = p.store_id
GROUP BY s.store_id, s.name
ORDER BY total_sales DESC;


-- Query 2: Top Selling Products

SELECT
    pr.sku,
    pr.name,
    COALESCE(SUM(pi.quantity), 0) AS quantity_sold,
    COALESCE(SUM(pi.quantity * pi.unit_price), 0) AS revenue
FROM public.product pr
LEFT JOIN public.purchase_item pi
    ON pr.sku = pi.sku
GROUP BY pr.sku, pr.name
ORDER BY quantity_sold DESC;


-- Query 3: Low Stock by Aisle

SELECT
    s.name AS store_name,
    a.aisle_number,
    a.category,
    pr.sku,
    pr.name AS product_name,
    i.quantity
FROM public.inventory i
JOIN public.store s
    ON i.store_id = s.store_id
JOIN public.product pr
    ON i.sku = pr.sku
JOIN public.aisle a
    ON i.store_id = a.store_id
    AND i.aisle_number = a.aisle_number
WHERE i.quantity < 50
ORDER BY s.store_id, a.aisle_number, i.quantity;