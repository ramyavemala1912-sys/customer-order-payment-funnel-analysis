Project  : Customer Order & Payment Funnel Analysis

USE ecommerce_analytics;

-- 1. OVERALL TRANSACTION SUMMARY
SELECT
    COUNT(*)                                                         AS total_transactions,
    SUM(amount)                                                      AS total_gmv,
    ROUND(AVG(amount), 2)                                            AS avg_order_value,
    SUM(CASE WHEN transaction_status = 'Success' THEN 1 ELSE 0 END) AS successful_transactions,
    SUM(CASE WHEN transaction_status = 'Failed'  THEN 1 ELSE 0 END) AS failed_transactions,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                AS failure_rate_pct
FROM transactions;

-- 2. PAYMENT FUNNEL DROP-OFF BY STATUS
SELECT
    transaction_status,
    COUNT(*)                                            AS transaction_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2)  AS percentage
FROM transactions
GROUP BY transaction_status
ORDER BY transaction_count DESC;

-- 3. FAILURE RATE BY PAYMENT METHOD
SELECT
    payment_method,
    COUNT(*)                                                         AS total,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)  AS failed,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                AS failure_rate_pct
FROM transactions
GROUP BY payment_method
ORDER BY failure_rate_pct DESC;

-- 4. FAILURE BREAKDOWN BY REASON
SELECT
    failure_reason,
    COUNT(*)                                            AS failure_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2)  AS percentage
FROM transactions
WHERE transaction_status = 'Failed'
  AND failure_reason IS NOT NULL
GROUP BY failure_reason
ORDER BY failure_count DESC;

-- 5. PEAK FAILURE HOURS
SELECT
    HOUR(transaction_date)                                           AS hour_of_day,
    COUNT(*)                                                         AS total_transactions,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)  AS failed,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                AS failure_rate_pct
FROM transactions
GROUP BY HOUR(transaction_date)
ORDER BY failure_rate_pct DESC
LIMIT 10;

-- 6. FAILURE RATE BY AMOUNT BUCKET
SELECT
    CASE
        WHEN amount < 50               THEN 'Small (< $50)'
        WHEN amount BETWEEN 50 AND 200 THEN 'Medium ($50–$200)'
        ELSE                                'Large (> $200)'
    END                                                              AS amount_bucket,
    COUNT(*)                                                         AS total,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)  AS failed,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                AS failure_rate_pct
FROM transactions
GROUP BY amount_bucket
ORDER BY failure_rate_pct DESC;

-- 7. REGIONAL PERFORMANCE (TOP 10 STATES)
SELECT
    customer_state,
    COUNT(*)                                                              AS total_transactions,
    ROUND(SUM(CASE WHEN transaction_status = 'Success' THEN amount ELSE 0 END), 2) AS revenue,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                     AS failure_rate_pct
FROM transactions
GROUP BY customer_state
ORDER BY failure_rate_pct DESC
LIMIT 10;

-- 8. DEVICE TYPE ANALYSIS
SELECT
    device_type,
    COUNT(*)                                                         AS total,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)  AS failed,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                AS failure_rate_pct
FROM transactions
GROUP BY device_type
ORDER BY failure_rate_pct DESC;

-- 9. NEW VS RETURNING CUSTOMER FAILURE RATE
SELECT
    CASE WHEN is_new_customer = 1 THEN 'New Customer' ELSE 'Returning Customer' END AS customer_type,
    COUNT(*)                                                         AS total,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)  AS failed,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                AS failure_rate_pct
FROM transactions
GROUP BY is_new_customer
ORDER BY failure_rate_pct DESC;

-- 10. MONTH-OVER-MONTH REVENUE & FAILURE TREND
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m')                                AS month,
    COUNT(*)                                                              AS total_transactions,
    ROUND(SUM(CASE WHEN transaction_status = 'Success' THEN amount ELSE 0 END), 2) AS revenue,
    SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END)       AS failed_transactions,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                     AS failure_rate_pct
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;

-- 11. TOP PRODUCT CATEGORIES BY REVENUE
SELECT
    product_category,
    COUNT(*)                                                              AS total_orders,
    ROUND(SUM(CASE WHEN transaction_status = 'Success' THEN amount ELSE 0 END), 2) AS revenue,
    ROUND(
        SUM(CASE WHEN transaction_status = 'Failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    )                                                                     AS failure_rate_pct
FROM transactions
GROUP BY product_category
ORDER BY revenue DESC;
