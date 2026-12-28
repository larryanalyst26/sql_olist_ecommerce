-- Show items with an average sold price greater than the average price of all items sold.

SELECT
    field3 as product_id,
    ROUND(AVG(field6), 2) AS average_price,
    ROUND((
        SELECT AVG(field6)
        FROM olist_order_items_dataset
    ), 2) AS average_price_all_items_sold
FROM olist_order_items_dataset
GROUP BY field3
HAVING AVG(field6) > (
    SELECT AVG(field6)
    FROM olist_order_items_dataset
)
ORDER BY average_price DESC;
