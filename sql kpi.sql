-- Finding Important KPIS
select * from fact_food_orders;

select * from fact_food_orders f
join dim_date dd on dd.date_id=f.date_id
join dim_location dl on dl.location_id =f.location_id
join dim_restaurant dr on dr.restaurant_id=f.restaurant_id
join dim_category dc on dc.category_id=f.category_id
join dim_dish dsh on dsh.dish_id=f.dish_id;


-- Basic KPIS
--TOTAL ORDERS
SELECT count(order_id) as total_orders
from fact_food_orders;

-- Total revenue
select sum(price) as total_revenue
from fact_food_orders;

-- Average Dish Price
select round(avg(price),2) as avg_price
from fact_food_orders;


-- Average Rating
select round(avg(rating),1) as avg_rating
from fact_food_orders ;

--Deep-Dive Business Analysis
--Date-Based Analysis
-- Monthly order trends
select d.year as year, 
	d.month as month,
	d.month_name,
	count(*) as total_orders
from fact_food_orders f
join dim_date d on d.date_id=f.date_id
group by d.year,d.month,d.month_name;



-- •	Quarterly order trends
select d.quarter as quarter, 
count(*) as total_orders
from fact_food_orders f 
join dim_date d on d.date_id=f.date_id
group by d.quarter;


-- •	Year-wise growth
select d.year as year, 
		count(*) as total_orders
from fact_food_orders f
join dim_date d on f.date_id=d.date_id
group by d.year;

--•	Day-of-week patterns
with  t1 as (select *,TO_CHAR(d.full_date, 'FMDay') AS day_name ,
						extract(dow from d.full_date) as day_number
					from fact_food_orders f 
						join dim_date d on d.date_id =f.date_id)
select day_name, count(*) as total_orders
from t1
group by day_name,day_number
order by day_number asc ;

-- Location-Based Analysis
--•	Top 10 cities by order volume
select l.city as cities, count(f.order_id) as total_order
from fact_food_orders f
join dim_location l on l.location_id=f.location_id
group by l.city
order by count(f.order_id) desc
limit 10;

--•	Revenue contribution by states
select l.state as states, sum(f.price) as revenue
from fact_food_orders f
join dim_location l on l.location_id=f.location_id
group by l.state
order by sum(f.price) desc
limit 10;

--Food Performance
-- •	Top 10 restaurants by orders
select * from fact_food_orders;
select dr.restaurant_name as restro, 
		count(f.order_id) as total_orders
from fact_food_orders f 
join dim_restaurant dr on dr.restaurant_id=f.restaurant_id 
group by dr.restaurant_name
order by count(f.order_id) desc;

-- •	Top categories (Indian, Chinese, etc.)
select c.category as category , 
	 count(f.order_id) as orders
from fact_food_orders f 
join dim_category c on c.category_id =f.category_id
group by c.category
order by orders desc;
-- •	Most ordered dishes

select d.dish_name as dishes, 
		count(*) as total_count
from fact_food_orders f 
join dim_dish d on d.dish_id=f.dish_id 
group by d.dish_name
order by total_count desc;

-- •	Cuisine performance → Orders + Avg Rating
select c.category  as category , 
		count(*) as total_orders,
		round(avg(f.rating),1) as avg_rating
from fact_food_orders f 
join dim_category c on c.category_id=f.category_id
group by c.category
order by total_orders desc, avg_rating desc;

-- Customer Spending Insights
-- Buckets of customer spend:
-- •	Under 100
-- •	100–199
-- •	200–299
-- •	300–499
-- •	500+
-- With total order distribution across these ranges.

select  price_range,count(order_id) as totals
from (
select order_id, price, case when price <100 then 'under 100'
			when price between 100 and 199 then '100-199'
			when price between 200 and 299 then '200-299'
			when price between 300 and 499 then '300-499'
			else '500+'
		end as price_range
from fact_food_orders) as t1 
group by price_range
order by totals desc; 


-- Ratings Analysis
--Distribution of dish ratings from 1–5.

select rating, 
count(*) as total_rating
from fact_food_orders 
group by rating 
order by total_rating desc;

























