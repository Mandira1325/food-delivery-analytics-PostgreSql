create database food_delivery_db;
use food_delivery_db;
select count(*) from food_data;
select * from food_data;


alter table food_data
rename column ï»¿State to state;

ALTER TABLE food_data
MODIFY COLUMN OrderDate date;

-- Data validation 
-- null check 
select 
sum( case when state is null then 1 else 0 end ) as null_state,
sum( case when city is null then 1 else 0 end ) as null_city,
sum( case when OrderDate is null then 1 else 0 end ) as null_OrderDate,
sum( case when Restaurant_Name is null then 1 else 0 end ) as Restaurant_Name,
sum( case when Location is null then 1 else 0 end ) as null_Location,
sum( case when Category is null then 1 else 0 end ) as null_Category,
sum( case when Dish_Name is null then 1 else 0 end ) as null_Dish_Name,
sum( case when Price is null then 1 else 0 end ) as null_Price,
sum( case when Rating is null then 1 else 0 end ) as null_Rating,
sum( case when Rating_Count is null then 1 else 0 end ) as null_Rating_Count
from food_data;

-- checking blank data--only for text we can check
select * 
from food_data 
where state=' ' or city=' '  or location=' '
	or restaurant_name =' 'or category=' ' or dish_name =' ';

-- duplicate detection--
select count(*) , city
from food_data 
group by city;



S