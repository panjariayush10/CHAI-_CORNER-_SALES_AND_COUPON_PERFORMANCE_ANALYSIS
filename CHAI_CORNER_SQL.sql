#QUERY1

SELECT outlet,
COUNT(*) AS order_count,
SUM(total) AS total_money_made
FROM orders
WHERE order_date >= '2025-11-01'
AND order_date < '2025-12-01'
GROUP BY outlet
ORDER BY total_money_made DESC;

#QUERY2

SELECT coupon_code,
COUNT(*) AS times_used,
SUM(discount) AS total_discount_given
FROM orders
WHERE coupon_code = 'WEEKEND20'
GROUP BY coupon_code;

#QUERY3

SELECT
 order_id,
 order_date,
 TO_CHAR(order_date::DATE, 'FMDay') AS weekday_name
FROM orders
WHERE coupon_code = 'WEEKEND20'
 AND EXTRACT(ISODOW FROM order_date::DATE) >= 1
 AND EXTRACT(ISODOW FROM order_date::DATE) <= 5;

#QUERY4

 SELECT
 CASE
 WHEN coupon_code = 'WEEKEND20' THEN 'Used WEEKEND20'
 ELSE 'Did Not Use WEEKEND20'
 END AS coupon_status,
 ROUND(AVG(subtotal), 2) AS average_subtotal
FROM orders
GROUP BY
 CASE
 WHEN coupon_code = 'WEEKEND20' THEN 'Used WEEKEND20'
 ELSE 'Did Not Use WEEKEND20'
 END;
