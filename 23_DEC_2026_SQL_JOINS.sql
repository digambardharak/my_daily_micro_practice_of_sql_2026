#===============    JOINS    ===================================================================================================

/*
in the sql practice there is no like python write a question ans wrote answer. 
in the sql we need a one databas for geting data without database we can not practice sql in actualway 
fr that first we use a datase or database
*/
USE zomato_practice_db;

/*
Now we can start our practice 
*/

-- 10 Very Basic SQL JOIN Practice Questions
-- Database: zomato_practice_db
-- Use only the six tables you provided. These questions focus exclusively on SQL JOINs.


/*
Q1. INNER JOIN – Customers and Orders
Display customer names and their order IDs.

Tables: customers2, orders
*/

SELECT c.customer_name, o.order_id
FROM customers2 c
INNER JOIN orders o
	ON c.customer_id = o.customer_id;
    
/*
Q2. INNER JOIN – Restaurants and Orders
Display restaurant names and their order IDs.

Tables: restaurants, orders
*/
SELECT r.restaurant_id, o.order_id
FROM restaurants r
INNER JOIN orders o
	ON r.restaurant_id = o.restaurant_id;

/*
Q3. INNER JOIN – Delivery Partners and Orders
Display delivery partner names and their order IDs.

Tables: delivery_partners, orders
*/
SELECT dp.partner_id, o.order_id
FROM delivery_partners dp
INNER JOIN orders o
	ON dp.partner_id = o.partner_id;
    
/*
Q4. INNER JOIN – Restaurants and Menu Items
Display restaurant names and menu item names.

Tables: restaurants, menu_items
*/
SELECT r.restaurant_name, mi.item_name
FROM restaurants r
INNER JOIN menu_items mi
	ON r.restaurant_id = mi.restaurant_id;

SELECT r.restaurant_name, mi.item_name
FROM menu_items mi
INNER JOIN restaurants r
	ON mi.restaurant_id = r.restaurant_id;
    