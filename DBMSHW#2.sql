-- *************************************************************
-- Safe updates
-- *************************************************************
set SQL_SAFE_UPDATES=0;     -- allow updates without strict restrictions
set FOREIGN_KEY_CHECKS=0;   -- turn off foreign key checks (safer for inserts/deletes)



-- *************************************************************
-- Data load checks
-- *************************************************************

select count(*) from chefs;        -- number of rows in chefs.csv
select count(*) from restaurants;  -- number of rows in restaurants.csv
select count(*) from works;        -- number of rows in works.csv 
select count(*) from foods;        -- number of rows in foods.csv
select count(*) from serves;       -- number of rows in serves.csv

-- notes:
-- these counts confirm that all the CSV files actually loaded into MySQL.
-- if the numbers match what we expect, the data import is good.



-- *************************************************************
-- Query 1: Average Price of Foods at Each Restaurant
-- *************************************************************
select serves.restID, 
       avg(foods.price) as avg_price
from   serves 
       join foods on serves.foodID = foods.foodID
group by serves.restID
order by serves.restID;

-- notes:
-- serves table links restaurants to foods
-- foods table has the prices
-- join them so we can grab price
-- group by restID so each restaurant gets its own average
-- order by restID just sorts the list



-- *************************************************************
-- Query 2: Maximum Food Price at Each Restaurant
-- *************************************************************
select serves.restID, 
       max(foods.price)
from   serves 
       join foods on serves.foodID = foods.foodID
group by serves.restID
order by serves.restID;

-- notes:
-- almost same as Query 1
-- but instead of avg(price) we use max(price)
-- this gives the single highest-priced menu item per restaurant



-- *************************************************************
-- Query 3: Count of Different Food Types Served at Each Restaurant
-- *************************************************************
select serves.restID, 
       count(distinct foods.type)
from   serves 
       join foods on serves.foodID = foods.foodID
group by serves.restID
order by serves.restID;

-- notes:
-- some foods have the same "type" (ex: appetizer, main, dessert)
-- count(distinct type) makes sure duplicates are not counted
-- result tells us how many different categories each restaurant offers



-- *************************************************************
-- Query 4: Average Price of Foods Served by Each Chef
-- *************************************************************
select chefs.chefID, 
       chefs.name, 
       avg(foods.price) as avg_price
from   chefs
       join works on chefs.chefID = works.chefID        -- connects chefs to the restaurants they work at
       join serves on works.restID = serves.restID      -- connects those restaurants to what they serve
       join foods on serves.foodID = foods.foodID       -- connects serves to the food data
group by chefs.chefID, chefs.name;

-- notes:
-- we need 4 tables here: chefs -> works -> serves -> foods
-- each join connects the chain
-- finally we take avg(price) for all foods linked back to each chef
-- group by chef so we don’t mix them together



-- *************************************************************
-- Query 5: Restaurant with the Highest Average Food Price
-- *************************************************************
select serves.restID, 
       avg(foods.price) as avg_price
from   serves
       join foods on serves.foodID = foods.foodID
group by serves.restID
order by avg_price desc      -- put most expensive restaurants first
limit 1;                     -- keep only the top one

-- notes:
-- same idea as Query 1 (average food price per restaurant)
-- but we sort descending by avg_price
-- limit 1 ensures only the single best (highest avg) restaurant comes back



-- *************************************************************
-- Extra Credit: Chef with Highest Average Food Price
-- *************************************************************
select chefs.name as chef_name,
       avg(foods.price) as avg_price,
       group_concat(restaurants.name, ', ') as restaurants
from   chefs
       join works on chefs.chefID = works.chefID
       join restaurants on works.restID = restaurants.restID
       join serves on restaurants.restID = serves.restID
       join foods on serves.foodID = foods.foodID
group by chefs.chefID, chefs.name
order by avg_price desc
limit 1;

-- notes:
-- we join chefs -> works -> restaurants -> serves -> foods (full chain)
-- avg(price) gives the chef’s average food cost
-- group_concat(restaurants.name) lists all restaurants the chef works at
-- group by chef so each is handled separately
-- sort by avg_price desc and limit 1 = the single top chef
