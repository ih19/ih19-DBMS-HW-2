You are working with a restaurant database (model) that tracks chefs, restaurants, and the foods served. 

chefs (chefID, name, specialty)
restaurants (restID, name, location)
works (chefID, restID) - indicates which chef works at which restaurant
foods (foodID, name, type, price) - information about each food item
serves (restID, foodID, date_sold) - records of which foods are served at which restaurant


Part 1

Create the following CSV files on your laptop and import the datafiles into their respective relations using MySQL Workbench's Import Wizard 
You can find instructions on how to use the Wizard in Module 3 / MySQL Server & Workbench Installation Guide
 

chefs.csv
chefID,name,specialty
1,John Doe,Italian
2,Jane Smith,Japanese
3,Alice Johnson,Mexican
4,Robert Brown,French
5,Emily Davis,Thai
6,Michael Wilson,Indian


restaurants.csv
restID,name,location
1,La Trattoria,New York
2,Sushi Haven,San Francisco
3,Taco Town,Los Angeles
4,Bistro Paris,Paris
5,Thai Delight,Bangkok
6,Indian Spice,Delhi


works.csv
chefID,restID
1,1
2,2
3,3
4,4
5,5
6,6
1,3
2,1
3,4
4,2
5,6
6,5


foods.csv
foodID,name,type,price
1,Pasta,Italian,12.00
2,Lasagna,Italian,15.00
3,Sushi,Rice,10.00
4,Tempura,Seafood,14.00
5,Tacos,Mexican,8.00
6,Burrito,Mexican,11.00
7,Coq au Vin,French,18.00
8,Crepes,French,9.00
9,Pad Thai,Thai,13.00
10,Green Curry,Thai,11.00
11,Butter Chicken,Indian,12.00
12,Paneer Tikka,Indian,15.00

 

serves.csv
restID,foodID,date_sold
1,1,2024-01-10
1,2,2024-01-11
2,3,2024-01-12
2,4,2024-01-13
3,5,2024-01-14
3,6,2024-01-15
4,7,2024-01-16
4,8,2024-01-17
5,9,2024-01-18
5,10,2024-01-19
6,11,2024-01-20
6,12,2024-01-21

 

Part II

Write a SQL query to answer each of the following:

1)Average Price of Foods at Each Restaurant
2)Maximum Food Price at Each Restaurant
3)Count of Different Food Types Served at Each Restaurant
4)Average Price of Foods Served by Each Chef
5)Find the Restaurant with the Highest Average Food Price 

6)Extra Credit: Determine which chef has the highest average 
price of the foods served at the restaurants where they work. 
Include the chef’s name, the average food price, and the names 
of the restaurants where the chef works. Sort the  results by 
the average food price in descending order.
