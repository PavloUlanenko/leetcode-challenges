WITH ordered AS (
    SELECT
        customer_id,
        MIN(order_date) AS order_date,
        MIN(customer_pref_delivery_date) AS delivery_date
    FROM Delivery
    GROUP BY customer_id
)
SELECT ROUND(
    AVG(
        CASE
            WHEN delivery_date = order_date THEN 1
            ELSE 0
        END
    ) * 100,
    2
) AS immediate_percentage
FROM ordered;

