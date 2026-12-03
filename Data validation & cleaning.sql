select * from food;

alter table food
rename column locality to location ;

-- Data validation and cleaning
-- null check 
select 
sum( case when state is null then 1 else 0 end ) as null_state,
sum( case when city is null then 1 else 0 end ) as null_city,
sum( case when order_date is null then 1 else 0 end ) as null_OrderDate,
sum( case when Restaurant_Name is null then 1 else 0 end ) as Restaurant_Name,
sum( case when Location is null then 1 else 0 end ) as null_Location,
sum( case when Category is null then 1 else 0 end ) as null_Category,
sum( case when Dish_Name is null then 1 else 0 end ) as null_Dish_Name,
sum( case when Price is null then 1 else 0 end ) as null_Price,
sum( case when Rating is null then 1 else 0 end ) as null_Rating,
sum( case when Rating_Count is null then 1 else 0 end ) as null_Rating_Count
from food;

-- checking blank data--only for text we can check
select * 
from food 
where state=' ' or city=' '  or location=' '
	or restaurant_name =' 'or category=' ' or dish_name =' ';

-- duplicate detection--
select count(*) as cnt, state, city, order_date, restaurant_name , location, 
			category, dish_name,price,rating, rating_count
from food 
group by state, city, order_date, restaurant_name , location, 
			category, dish_name,price,rating, rating_count
having count(*) >1;

--deletion of duplicate data
with table1 as (
			select *, 
			row_number() over(partition by state, city, order_date, restaurant_name , location, 
			category, dish_name,price,rating, rating_count order by (select null)
			) as rn 
			from food
			)
delete from table1 
where rn>1;






