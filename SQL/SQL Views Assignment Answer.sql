create view Q1 as select c.name,sum(o.amount) as total_revenue from orders o inner join customers c on c.customer_id=o.customer_id group by c.name;
select * from Q1;

create view Q2 as select c.name,count(o.customer_id) as order_number from orders o inner join customers c on c.customer_id=o.customer_id 
group by c.name having count(o.customer_id) >= 3;
select * from Q2;

create view Q3 as select c.name,avg(o.amount) as average_revenue from orders o inner join customers c on c.customer_id=o.customer_id group by c.name;
select * from Q3;

create view Q4 as select p.product_name,sum(o.amount) as total_revenue from orders o 
inner join products p on o.product_id=p.product_id group by p.product_name;
select * from Q4;

create view Q5 as select p.product_name,sum(o.quantity) as total_revenue from orders o 
inner join products p on o.product_id=p.product_id group by p.product_name;
select * from Q5;

create view Q6 as select dayname(order_date) as Days,count(distinct(order_id)) as order_count from orders group by order_date;
select * from Q6;

create view Q7 as select dayname(order_date) as Days,sum(amount) as total_sales from orders group by order_date;
select * from Q7;

create view Q8 as select payment_method,sum(payment_amount) as total_collected from payments group by payment_method;
select * from Q8;

create view Q9 as select dayname(payment_date) as Days,sum(payment_amount) as total_collected from payments group by payment_date;
select * from Q9;

create view Q10 as select carrier,COUNT(*) as shipment_count,min(shipping_date) as first_shipping_date,max(shipping_date) as last_shipping_date 
from shipments group by carrier;
select * from Q10;
-----------------------------------------------------------------------------------------------------------------------------------------------------
create view Q11 as select o.order_id,c.name,o.order_date,case when o.order_date=s.shipping_date then "Shipped" Else "Not Shipped" End 
as shipped_status from orders o inner join customers c on c.customer_id=o.customer_id
inner join shipments s on s.order_id=o.order_id;
select * from Q11;

create view Q12 as select product_name,price, case when price between 180 and 1200 then "Premium"
when price between 85 and 150 then "Standard" Else "Budget" End as Price_band from products order by price desc;
select * from Q12;