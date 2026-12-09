---- Adding Czech geography to customers
--Add new columns 'city-mesto', 'postal_code-psc' in the table customers
ALTER TABLE customers ADD COLUMN city VARCHAR(50);
ALTER TABLE customers ADD COLUMN postal_code VARCHAR(10);

UPDATE customers 
SET city = CASE 
        WHEN customer_id % 5 = 0 THEN 'Praha'
        WHEN customer_id % 5 = 1 THEN 'Brno'
        WHEN customer_id % 5 = 2 THEN 'Ostrava'
        WHEN customer_id % 5 = 3 THEN 'Plzeň'
        ELSE 'Liberec'
        END,
    postal_code = CASE 
        WHEN customer_id % 5 = 0 THEN '110 00'
        WHEN customer_id % 5 = 1 THEN '602 00'
        WHEN customer_id % 5 = 2 THEN '702 00'
        WHEN customer_id % 5 = 3 THEN '301 00'
        ELSE '460 01'
    END;     
--Adding new columns in the table orders 
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
--Adding Czech payment methods
update orders o 
SET payment_method = CASE 
    WHEN total_price > 1000 THEN 'Bankovní převod' -- Bank Transfer
    WHEN order_id % 3 = 0 THEN 'Dobírka'           -- cash on delivery
    WHEN order_id % 3 = 1 THEN 'Platba kartou online'  --credit  card
    ELSE 'Apple Pay / Google Pay'
END; 
 --Increasing the character limit for the shipping_partner column to 50 
ALTER TABLE shipments 
ALTER COLUMN shipping_partner TYPE VARCHAR(50);
--Localizing shipping carriers to Czech market - rename shipping_method
UPDATE shipments s  
SET shipping_partner = CASE
when shipping_partner = 'UPS' then 'PPL'
when shipping_partner = 'FedEx' then 'Zásilkovna (Packeta)'
when shipping_partner = 'DHL' then 'Česká Pošta (Balikovna)'
else 'Osobní odběr (AlzaBox)'
end; 

--  Creating an intermediate table order_items
CREATE TABLE IF NOT EXISTS public.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price NUMERIC(10, 2) NOT NULL,
    
    -- Linking to orders
    CONSTRAINT fk_items_orders FOREIGN KEY (order_id) 
        REFERENCES public.orders(order_id) ON DELETE CASCADE,
        
    -- Linking to products
    CONSTRAINT fk_items_products FOREIGN KEY (product_id) 
        REFERENCES public.products(product_id) ON DELETE CASCADE
);

-- Populating order_items with data: linking existing orders to products
INSERT INTO public.order_items (order_id, product_id, quantity, unit_price)
SELECT 
    o.order_id,
    p.product_id,
    -- Random quantity from 1 to 3 items:
    (1 + (o.order_id + p.product_id) % 3) AS quantity,
    p.price AS unit_price
FROM public.orders o
JOIN public.products p ON (o.order_id % 10) = (p.product_id % 10) -- Distribute products evenly across orders
LIMIT 1000; -- Limit by database size

--checking in shipments and others tables
select *
from shipments s 

select *
from support_inquiries si 

select *
from customers c

select *
from products p

select *
from shipments s 


