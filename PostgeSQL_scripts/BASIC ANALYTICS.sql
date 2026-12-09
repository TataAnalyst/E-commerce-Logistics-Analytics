
--            BASIC ANALYTICS

--1/ Which clients live in Prague?

select c.customer_id
      ,c.full_name
      ,c.email 
      ,c.city
      ,to_char(c.registration_date, 'YYYY')   as rok_registrace
from customers c 
where c.city  = 'Praha' 
--in case, if we can see 'year',for.ex.2022 or any other year
and to_char(c.registration_date, 'YYYY') = '2022'   
order by 2, 5 asc; 

--2/ Top 5 most expensive orders

select o.order_id 
    ,o.total_price 
    ,o.payment_method 
from orders o 
order by total_price desc 
limit 5;

--3/  How many orders were sent via "Zásilkovna" in 2022year?

select COUNT(s.shipment_id ) as pocet_objednavek
from shipments s 
where shipping_partner = 'Zásilkovna (Packeta)'
and s.shipment_date between '2022-01-01'and '2022-12-31'

--4/ Which products are running low in stock?

select *
from products p 
where p.stock_quantity  < 70
order by 5 asc 

--5/ Recent Customer Orders & Revenue Overview

select o.order_id
     ,c.full_name  as jmeno_zakaznika
     ,c.city       as mesto 
     ,o.total_price  as celkova_cena_usd
     ,o.order_date
from orders o 
join customers c on o.customer_id = c.customer_id 
order by o.order_date desc 
--limit 10;

--6/ Who ordered what?
select o.order_id
     ,o.order_date
     ,c.full_name    as jmeno_zakaznika
     ,c.city         as mesto
     ,o.total_price  as celkova_cena_usd
--We collect all the items in the order into a single line, separated by commas:
     ,STRING_AGG(p.product_name || ' (' || oi.quantity || 'ks)', ', ') AS zakoupene_zbozi
 from orders o 
join customers c on o.customer_id = c.customer_id 
join order_items oi on o.order_id = oi.order_id 
join products p on oi.product_id = p.product_id 
group by 1, 2, 3, 4, 5
order by o.order_date desc 
