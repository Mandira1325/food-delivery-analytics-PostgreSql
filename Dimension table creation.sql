-- creating schemas
-- dimension tables
create table dim_date(ord)

-- date table
select * from dim_date;



INSERT INTO fact_food_orders(
date_id, Price, Rating,
Rating_Count, location_id,
restaurant_id, category_id, dish_id)
SELECT
dd.date_id,
s.Price,
s.Rating,
s.Rating_Count,
dl.location_id, 
dr.restaurant_id, 
dc.category_id, 
dsh.dish_id
FROM food s
JOIN dim_date dd
ON dd.Full_Date = s.Order_Date
JOIN dim_location dl
ON dl.State = s.State
AND dl.City = s.City
AND dl.Location = s.Location
JOIN dim_restaurant dr
ON dr. Restaurant_Name = s. Restaurant_Name
JOIN dim_category dc
ON dc. Category = s. Category
JOIN dim_dish dsh
ON dsh.Dish_Name = s.Dish_Name;



select * from fact_food_orders;

































