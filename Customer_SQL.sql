use project_customer_segmentation;

select * from customer;

SELECT *
FROM customer
LIMIT 10;

select count(*) AS total_rec
from customer;

describe customer;

# Gender Distribution

select gender,count(*) as total_cust
from customer
group by gender;

# Product Category Distribution

select category,count(*) as total_purchase
from customer
group by category
order by total_purchase desc;


# Payment Method Distribution

select payment_method, count(*) as total_trans
from customer
group by payment_method;


# Total Revenue

SELECT SUM(quantity * price) as total_revenue
from customer;

# Gender wise Revenue

select gender, count(*) as total_order,
		sum(quantity) as total_products,
        sum(quantity * price) as total_reveneu
        from customer
        group by gender;
 
 #Age Group wise Shopping Analysis
 
SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN 'Teenagers'
        WHEN age BETWEEN 26 AND 35 THEN 'Young Adults'
        WHEN age BETWEEN 36 AND 45 THEN 'Adults'
        WHEN age BETWEEN 46 AND 55 THEN 'Middle Age'
        ELSE 'Seniors'
    END AS age_group,

    COUNT(*) AS total_orders,
    SUM(quantity) AS total_products,
    SUM(quantity * price) AS total_revenue

FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;

# Category wise Revenue

SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_products,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY category
ORDER BY total_revenue DESC;

#Payment Method Analysis

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY payment_method
ORDER BY total_revenue DESC;

SELECT
    gender,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_products,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer), 2
    ) AS percentage
FROM customer
GROUP BY gender;

SELECT
    gender,
    category,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS revenue
FROM customer
GROUP BY gender, category
ORDER BY gender, revenue DESC;

SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    category,
    COUNT(*) AS total_orders,
    SUM(quantity * price) AS revenue
FROM customer
GROUP BY age_group, category
ORDER BY age_group, revenue DESC;

SELECT
    gender,
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(quantity * price) AS revenue
FROM customer
GROUP BY gender, payment_method
ORDER BY gender, revenue DESC;

SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    payment_method,
    COUNT(*) AS transactions,
    SUM(quantity * price) AS revenue
FROM customer
GROUP BY age_group, payment_method
ORDER BY age_group, transactions DESC;

SELECT
    shopping_mall,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_products,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY shopping_mall
ORDER BY total_revenue DESC;
