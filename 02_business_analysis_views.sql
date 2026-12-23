USE olist_ecommerce;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT 
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    COALESCE(ct.product_category_name_english, 'uncategorized') AS category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price) AS gross_revenue,
    SUM(oi.freight_value) AS total_freight
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY sales_month, category;
        
        
CREATE OR REPLACE VIEW vw_delivery_reviews AS
SELECT 
    o.order_id,
    c.customer_unique_id,
    c.customer_state,
    DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) AS delay_days,
    CASE 
        WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0 THEN 'Delayed'
        ELSE 'On Time'
    END AS delivery_status,
    r.review_score
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered';

-- FREIGHT AND CANCELATION BY STATE--

CREATE OR REPLACE VIEW vw_state_performance AS
select
	c.customer_state,
    count(distinct o.order_id) as total_orders,
    sum(case when o.order_status = 'canceled' then 1 else 0 end) as canceled_orders,
    round(avg(oi.price), 2) as avg_price,
    round(avg(oi.freight_value), 2) as avg_freight,
    round(sum(oi.price), 2) as total_revenue
from orders o
inner join customers c on o.customer_id = c.customer_id
left join order_items oi on o.order_id = oi.order_id
group by c.customer_state;




CREATE OR REPLACE VIEW vw_payments_summary  as
select
	op.payment_type,
    op.payment_installments,
    count(distinct op.order_id) as total_orders,
    round(avg(op.payment_value), 2) as avg_ticket,
    round(sum(op.payment_value), 2) as total_paid
from order_payments op
inner join orders o on op.order_id = o.order_id
where o.order_status = 'delivered'
group by op.payment_type, op.payment_installments;


SELECT * FROM vw_payments_summary;
    