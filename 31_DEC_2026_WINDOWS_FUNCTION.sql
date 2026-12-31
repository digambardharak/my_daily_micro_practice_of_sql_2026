# 10 micro-coding SQL Window Function questions

# use database for solving problems 
USE zomato_practice_db;
/*
1. Restaurant Rating Rank (RANK() vs DENSE_RANK())
Business Goal: Zomato wants to display a leaderboard of all restaurants ordered by rating from highest to lowest.

Task: Display restaurant_name, city, rating, along with both RANK() and DENSE_RANK() ordered by rating DESC.

Tables: restaurants
*/
SELECT restaurant_name, city, rating
FROM restaurants;

SELECT
    restaurant_name,
    city,
    rating,
    RANK() OVER (ORDER BY rating DESC) AS rating_rank,
    DENSE_RANK() OVER (ORDER BY rating DESC) AS dense_rating_rank
FROM restaurants
ORDER BY rating DESC, restaurant_name ASC;

/*
2. Most Expensive Item per Restaurant (ROW_NUMBER())
Business Goal: Highlight the single priciest signature dish for each restaurant on the app's home banner.

Task: Return restaurant_id, item_name, and price for only the #1 highest-priced menu item per restaurant.

Tables: menu_items
*/

WITH ranked_items AS (
    SELECT
        restaurant_id,
        item_name,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY restaurant_id
            ORDER BY price DESC, item_name ASC
        ) AS rn
    FROM menu_items
)
SELECT
    restaurant_id,
    item_name,
    price
FROM ranked_items
WHERE rn = 1;
