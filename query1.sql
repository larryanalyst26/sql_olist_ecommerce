-- Rank sellers by category.

WITH category_sales AS (
SELECT
	p.field2 AS category,
	i.field4 AS seller_id,
	SUM(i.field6) AS total_sales
FROM olist_order_items_dataset i
JOIN olist_products_dataset p
ON i.field3 = p.field1
JOIN olist_orders_dataset o
ON i.field1 = o.field1
WHERE o.field3 = 'delivered'   -- Filtering only for sales that have been successfully completed
GROUP BY p.field2, i.field4
)
SELECT
	category,
	seller_id,
	RANK() OVER (
	PARTITION BY category
	ORDER BY total_sales DESC) AS ranking,
	total_sales
FROM category_sales
WHERE category IS NOT NULL;
