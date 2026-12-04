-- 1. Show the total payment attempts, successful attempts, failed attempts, pending attempts, and overall success rate.
SELECT
COUNT(*) AS total_attempts,
SUM(status = 'SUCCESS') AS successful,
SUM(status = 'FAILED') AS failed,
SUM(status = 'PENDING') AS pending
FROM transactions;
-- 2. Calculate the attempted transaction volume, successful transaction count, success rate, and successful payment value for each payment method.
SELECT channel,
COUNT(*) AS attempts,
SUM(status = 'SUCCESS') AS successful,
ROUND(AVG(status = 'SUCCESS') * 100, 2) AS success_rate,
SUM(CASE WHEN status = 'SUCCESS' THEN amount ELSE 0 END) AS successful_payment

FROM transactions
GROUP BY channel;
-- 3. Compare App, Web, and POS channels by payment success rate. Sort from highest to lowest.
SELECT
channel,
ROUND(AVG(status = 'SUCCESS') * 100, 2) AS success_rate
FROM transactions
GROUP BY channel
ORDER BY success_rate DESC;
-- 4. Find the top five merchants with the highest total successful payment value. Include their merchant category.
SELECT
m.merchant_name,
m.category,
SUM(t.amount) AS total_value
FROM transactions t
JOIN merchants m
ON t.merchant_id = m.merchant_id
WHERE t.status = 'SUCCESS'
GROUP BY m.merchant_name,m.category
ORDER BY total_value DESC
LIMIT 5;
-- 5. Identify merchants with at least 30 payment attempts whose failure rate is higher than the platform's overall average failure rate.
SELECT
    t.txn_id,
    t.status,
    c.reason
FROM transactions t
LEFT JOIN chargebacks c
    ON t.txn_id = c.txn_id
WHERE t.status = 'FAILED'
group by  c.reason;
-- 6. Find the most frequent reasons for failed payments and calculate their percentage contribution to total failed transactions.
SELECT
    c.reason,
    COUNT(txn_id) AS total_failures
FROM chargebacks c
GROUP BY c.reason
ORDER BY total_failures DESC;
-- 7. Calculate monthly attempted transactions, successful transactions, successful transaction value, and success rate.
SELECT
MONTH(txn_time) AS month,
COUNT(*) AS attempts,
SUM(status = 'SUCCESS') AS successful,
SUM(CASE WHEN status = 'SUCCESS' THEN amount ELSE 0 END) AS revenue
FROM transactions
GROUP BY MONTH(txn_time)
order by month(txn_time);
-- 8. Segment customers into one-time, 2–5, and 6+ successful payments. Calculate the number of customers in each segment.
SELECT
    customer_segment,
    COUNT(*) AS total_customers
FROM
(
    SELECT
        user_id,
        CASE
            WHEN COUNT(*) = 1 THEN 'One-Time'
            WHEN COUNT(*) BETWEEN 2 AND 5 THEN '2-5 Payments'
            ELSE '6+ Payments'
        END AS customer_segment
    FROM transactions
    WHERE status = 'SUCCESS'
    GROUP BY user_id
) AS a
GROUP BY customer_segment;
-- 9. Flag unusually large transactions.
SELECT *
FROM transactions
WHERE amount > (SELECT AVG(amount) FROM transactions);
-- 10. Analyze device counts per user.
SELECT
    user_id,
    device_type,
    COUNT(*) AS total_devices
FROM devices
GROUP BY user_id, device_type
ORDER BY user_id desc;
-- 11. Find abnormal days with LAG().
SELECT
    txn_day,
    total_txn,
    previous_day,
    CASE
        WHEN total_txn > previous_day * 1.5
        THEN 'Abnormal'
        ELSE 'Normal'
    END AS day_status
FROM (
    SELECT
        DATE(txn_time) AS txn_day,
        COUNT(*) AS total_txn,
        LAG(COUNT(*)) OVER (
            ORDER BY DATE(txn_time)
        ) AS previous_day
    FROM transactions
    GROUP BY DATE(txn_time)
) AS a;
-- 12. Rank merchants within category.
SELECT
    merchant_id,merchant_name, 
    RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS merchant_rank
FROM transactions
GROUP BY merchant_id;
-- 13. Calculate second-transaction rate.
SELECT
    user_id,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY user_id
HAVING COUNT(*) >= 2;
-- 14. Find failed-then-successful transaction patterns.
SELECT
    user_id,
    txn_id,
    status,
    LAG(status) OVER (
        PARTITION BY user_id
        ORDER BY txn_time
    ) AS previous_status
FROM transactions;
-- 15. Build a monthly risk dashboard.
SELECT
    MONTH(txn_time) AS month,
    COUNT(*) AS total,
    SUM(status = 'Success') AS successful,
    SUM(status = 'Failed') AS failed,
    SUM(status = 'Pending') AS pending
FROM transactions
GROUP BY MONTH(txn_time)
ORDER BY month;


