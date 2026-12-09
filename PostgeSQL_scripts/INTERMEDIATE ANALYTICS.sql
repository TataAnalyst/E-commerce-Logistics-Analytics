--          INTERMEDIATE ANALYTICS

--7/ Find the most loyal customers — those who have placed 3 or more orders.
select 
      c.full_name   as jmeno_zakaznika
      ,c.city
      ,count(o.order_id )  as pocet_objednavek
      ,ROUND(SUM(o.total_price ), 2)   as total_revenue
from customers c 
join orders o  on c.customer_id  = o.customer_id 
group by 1, 2
having count(o.order_id ) >= 3
order by 4 asc;

-- 8/ Which payment methods are popular in specific cities?
select   
     c.city          as mesto
    ,o.payment_method  as platebni_metoda
    ,ROUND(SUM(o.total_price ), 2)  as celkova_castka_usd
from customers c   
join orders o on c.customer_id = o.customer_id 
group by 1, 2 
order by 1 asc, 3 desc; 

--9/ Let’s categorize our orders into "Small" (up to 500 CZK), -- "Medium" (from 500 to 1500 CZK),
-- and "Large" (over 1500 CZK),and see which type of order we have the most of. We can use CTE Creating a "draft" named OrderSegments

WITH OrderSegments AS (
select  o.order_id ,o.total_price 
     ,CASE
     	WHEN total_price <500 THEN 'Mala'
     	WHEN total_price BETWEEN 500 AND 1500 THEN 'Stredni'
     	ELSE  'Velka'
     END as segment_velikosti
 from orders o 
)
-- working with this draft as if it were a regular table
select  segment_velikosti ,COUNT(*) as pocet_objednavek ,ROUND(SUM(total_price)::numeric, 2) as celkova_trzba_usd
from OrderSegments
group by 1
order by 2 desc; 

  
--10/  Residents (customers) of which cities reach out to support most often? 
--which Czech cities generate the highest number of inquiries to customer service.

select
     c.customer_id 
     ,c.full_name  as jmeno_zakaznika
     ,c.city  as mesto
     ,count(si.inquiry_id )  as pocet_dotazu
     ,count(case when si.issue_type = 'order_status' THEN 1 END) AS dotazy_na_status
     ,count(case when si.issue_type = 'refund' then 1 end)  as dotazy_na_vraceni
from customers c  
join support_inquiries si on c.customer_id = si.customer_id 
group by 1, 2
order by 4 desc;

--11/ Which product categories have the highest sales volume?
select 
     p.category 
     ,ROUND(SUM(p.price)::numeric, 3)  as celkova_trzba_usd
from products p 
group by 1
order by 2 desc; 

--12/ Analyzing the impact of coupons on orders: The total number of orders placed with and without coupons.
--The total revenue generated in both categories. Most importantly, the average order value for purchases made 
--with and without a coupon (do people spend more when they have a discount?)
select 
    case
    when coupon_applied = true then 's pouzitim kuponu'
    else 'bez pouziti kuponu'
    end  as pouziti_kuponu
    ,COUNT(o.order_id )  as pocet_objednavek
    ,ROUND(SUM(o.total_price)::numeric,  2)    as celkove_trzby_usd
-- nejdulezitejsi velicina
    ,ROUND(AVG(o.total_price)::numeric, 2)    as prumerna_objednavka_usd
from orders o
--join customers c on o.customer_id = c.customer_id 
--WHERE registration_date between '2020-01-01' and '2020-12-31'
group by o.coupon_applied 
order by 3 desc;

--13/ Registered customers who do not make any purchases have a "passive" status.
select 
      c.customer_id as zakaznik
     ,c.full_name   as jmeno_zakaznika
     ,c.email 
     ,c.city      as mesto
     ,c.registration_date 
     ,o.order_id 
from customers c 
left join orders o on c.customer_id  = o.customer_id
where o.order_id is null 
order by c.registration_date asc 

--14/ Efficiency of delivery services as a function of order value. Check which courier services 
--most frequently handle high-value orders versus low-value ones (for example, 
--it might be the case that large appliances are shipped via PPL, while smaller items go through Zásilkovna).
select s.shipping_partner  as dopravce
     ,s.delivery_status
     ,count(o.order_id)   as pocet_objednavek
     ,round(sum(o.total_price)::numeric,  2) as celkove_trzby_usd
     ,round(avg(o.total_price )::numeric ,2)  as prumerna_cena_objednavky_usd
from orders o 
join shipments s on o.order_id = s.order_id 
group by 1, 2
order by 4 desc;

--15/ Identifying orders with long dispatch times (Orders + Shipping)
--Task: Identify orders that remained in the warehouse for more than 2 days before being handed over to the carrier.
select o.order_id 
     ,c.full_name  as jmeno_zakaznika
     ,o.order_date  as datum_objednavky
     ,s.shipment_date  as datum_odesilany
     ,s.shipment_date::date - o.order_date::date  as dny_na_skladu
     ,s.delivery_status
     ,s.shipping_partner  as dopravce 
from orders o 
join customers c on o.customer_id = c.customer_id 
join shipments s on o.order_id = s.order_id 
where(s.shipment_date::date - o.order_date::date) > 2
--I noticed anomalies in the data where the time gap between an order and its shipment was unrealistic
-- (hundreds of days), so I excluded these from the SLA analysis, 
-- keeping only reasonable lead times of up to 14 days.
and (s.shipment_date::date - o.order_date::date) < 14
order by dny_na_skladu desc;