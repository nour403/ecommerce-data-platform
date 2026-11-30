WITH items_per_order AS (
    SELECT order_id, COUNT(*) AS item_rows
    FROM raw.order_items
    GROUP BY order_id
),
payments_per_order AS (
    SELECT
        order_id,
        COUNT(*) AS payment_rows,
        SUM(payment_value::numeric) AS payment_total
    FROM raw.order_payments
    GROUP BY order_id
)
SELECT
    COUNT(*) AS matched_orders,
    SUM(i.item_rows) AS item_rows_before_join,
    SUM(i.item_rows * p.payment_rows) AS rows_after_direct_join,
    ROUND(SUM(p.payment_total), 2) AS actual_payment_total,
    ROUND(SUM(i.item_rows * p.payment_total), 2) AS payment_total_after_direct_join
FROM items_per_order AS i
JOIN payments_per_order AS p USING (order_id);