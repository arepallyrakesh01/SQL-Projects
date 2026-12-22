CREATE SCHEMA IF NOT EXISTS module9;
SET search_path TO module9;

CREATE TABLE orders (
    order_id        INT PRIMARY KEY,
    customer_id     INT,
    order_quantity  INT,
    order_amount    DECIMAL(8,2),
    promo_code      VARCHAR(20),
    order_timestamp TIMESTAMP
);

INSERT INTO orders VALUES
(1, 501, 8, 200.00, NULL,     '2026-01-05 09:15:00'),
(2, 502, 3, 100.00, 'SAVE10', '2026-01-18 14:40:00'),
(3, 503, 1,  30.00, NULL,     '2026-02-02 19:05:00'),
(4, 501, 2,  75.00, NULL,     '2026-02-14 11:30:00'),
(5, 504, 6, 320.00, 'SAVE10', '2026-03-09 08:45:00');

select order_id,order_amount,
case
when order_amount >= 150 then 'premium priority'
when order_amount >= 50 and order_amount < 150 then 'standard shipping'
else 'budget processing' 
end as shipping_tier
from orders ;

select order_id,order_quantity,
case
when order_quantity > 5 then 'Bulk Purchase'
when order_quantity= 5 and  order_quantity > 2 then 'Standard Purchase'
else 'Single Item'
end as purchase_type
from orders;

select order_id,promo_code,
coalesce(promo_code, 'no_promo')as cleaned_promo_code
from orders;

select order_timestamp,order_id,
extract (year from order_timestamp) as order_year,
extract (month from order_timestamp) as order_month,
extract (hour from order_timestamp) as order_hour
from orders;

select 
extract(month from order_timestamp)isolated_month,
sum(order_amount) as monthly_gross_revenue
from orders
group by extract(month from order_timestamp)
order by isolated_month asc;

select order_id,
order_timestamp+interval '7 days' as expected_delivery
from orders;

select order_timestamp from orders;
