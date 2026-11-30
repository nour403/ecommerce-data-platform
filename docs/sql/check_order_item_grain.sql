SELECT
    COUNT(*) AS item_rows,
    COUNT(DISTINCT order_id) AS orders_with_items,
    COUNT(DISTINCT (order_id, order_item_id)) AS unique_item_keys,
    COUNT(*) - COUNT(DISTINCT (order_id, order_item_id)) AS duplicate_key_rows
FROM raw.order_items;