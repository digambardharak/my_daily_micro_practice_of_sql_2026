/*
1. Database schema – Zomato
USE zomato_practice_db;

You have six tables.

1. customers2
Column	Data type
customer_id	INT (PK)
customer_name	VARCHAR
city	VARCHAR
phone	VARCHAR

2. restaurants
Column	Data type
restaurant_id	INT (PK)
restaurant_name	VARCHAR
city	VARCHAR
rating	DECIMAL

3. delivery_partners
Column	Data type
partner_id	INT (PK)
partner_name	VARCHAR
city	VARCHAR

4. menu_items
Column	Data type
menu_item_id	INT (PK)
restaurant_id	INT (FK)
item_name	VARCHAR
category	VARCHAR
price	DECIMAL

5. orders
Column	Data type
order_id	INT (PK)
customer_id	INT (FK)
restaurant_id	INT (FK)
partner_id	INT (FK, NULL allowed)
order_date	DATE
order_status	VARCHAR

6. order_items
Column	Data type
order_item_id	INT (PK)
order_id	INT (FK)
menu_item_id	INT (FK)
quantity	INT
item_price	DECIMAL
*/

# 2. Five comprehensive SQL questions

-- Question 1 – Complete Restaurant Performance Analysis
/* 
Business scenario:

Zomato management wants to identify its best-performing restaurants based on customer orders, revenue, customer activity and restaurant ratings.

Your task:

Write one SQL query using CTEs and multiple joins to generate a restaurant performance report.

Requirements:
1. Display restaurant ID, restaurant name, city and rating.
2. Calculate total number of orders received by each restaurant.
3. Calculate total revenue using quantity * item_price.
4. Calculate total items sold.
5. Calculate the number of unique customers who ordered from each restaurant.
6. Calculate average order value.
7. Calculate the number of successful, cancelled and pending orders using conditional aggregation.
8. Include only restaurants with at least 3 orders.
9. Use a subquery to identify restaurants whose revenue is greater than the overall average restaurant revenue.
10. Rank restaurants by revenue using a window function.
11. Categorize restaurants using CASE:
    - Revenue above 50,000: High Performance
    - Revenue between 20,000 and 50,000: Medium Performance
    - Revenue below 20,000: Low Performance
12. Display the top 5 restaurants based on revenue.
SQL concepts to use:
- SELECT, DISTINCT, WHERE
- INNER JOIN, LEFT JOIN
- GROUP BY, HAVING
- COUNT(), SUM(), AVG()
- CASE WHEN
- CTE (WITH)
- Subquery
- Window function (RANK())
- ORDER BY, LIMIT
- NULL handling
Expected output structure:
Restaurant	Orders	Customers	Revenue	Avg Order Value	Rank
Restaurant A	15	10	25000	1666.67	1
Restaurant B	12	8	18000	1500	2
*/
USE zomato_practice_db;

WITH order_details AS (

    -- STEP 1: Combine orders, customers and order items
    SELECT
        o.order_id,
        o.restaurant_id,
        o.customer_id,
        o.order_status,
        oi.menu_item_id,
        oi.quantity,
        oi.item_price

    FROM orders o

    INNER JOIN customers2 c
        ON o.customer_id = c.customer_id

    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id
),

restaurant_summary AS (

    -- STEP 2: Calculate restaurant-wise performance
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,
        r.rating,

        -- Total orders (all statuses)
        COUNT(DISTINCT od.order_id) AS total_orders,

        -- Total unique customers
        COUNT(DISTINCT od.customer_id) AS unique_customers,

        -- Successful orders
        COUNT(DISTINCT
            CASE
                WHEN od.order_status = 'Delivered'
                THEN od.order_id
            END
        ) AS successful_orders,

        -- Cancelled orders
        COUNT(DISTINCT
            CASE
                WHEN od.order_status = 'Cancelled'
                THEN od.order_id
            END
        ) AS cancelled_orders,

        -- Pending orders
        COUNT(DISTINCT
            CASE
                WHEN od.order_status IN ('Placed', 'Preparing')
                THEN od.order_id
            END
        ) AS pending_orders,

        -- Revenue from delivered orders only
        COALESCE(
            SUM(
                CASE
                    WHEN od.order_status = 'Delivered'
                    THEN od.quantity * od.item_price
                    ELSE 0
                END
            ), 0
        ) AS total_revenue,

        -- Total items sold in delivered orders
        COALESCE(
            SUM(
                CASE
                    WHEN od.order_status = 'Delivered'
                    THEN od.quantity
                    ELSE 0
                END
            ), 0
        ) AS total_items_sold

    FROM restaurants r

    LEFT JOIN order_details od
        ON r.restaurant_id = od.restaurant_id

    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city,
        r.rating

),

restaurant_metrics AS (

    -- STEP 3: Calculate average order value
    SELECT
        *,
        ROUND(
            total_revenue / NULLIF(successful_orders, 0),
            2
        ) AS average_order_value

    FROM restaurant_summary

),

qualified_restaurants AS (

    -- STEP 4: Filter restaurants using HAVING-equivalent logic
    SELECT *

    FROM restaurant_metrics

    WHERE total_orders >= 3

      -- Revenue must be greater than overall average revenue
      AND total_revenue > (

          SELECT AVG(total_revenue)
          FROM restaurant_summary

      )

),

ranked_restaurants AS (

    -- STEP 5: Rank restaurants and categorize performance
    SELECT
        *,

        RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank,

        CASE
            WHEN total_revenue > 50000
                THEN 'High Performance'

            WHEN total_revenue >= 20000
                 AND total_revenue <= 50000
                THEN 'Medium Performance'

            ELSE 'Low Performance'

        END AS performance_category

    FROM qualified_restaurants

)

-- STEP 6: Generate final restaurant performance report
SELECT
    restaurant_id,
    restaurant_name,
    city,
    rating,
    total_orders,
    unique_customers,
    successful_orders,
    cancelled_orders,
    pending_orders,
    total_items_sold,
    total_revenue,
    average_order_value,
    revenue_rank,
    performance_category

FROM ranked_restaurants

ORDER BY total_revenue DESC

LIMIT 5;


# Question 2 – Customer Behaviour and Lifetime Value Analysis
/*
Business scenario:

Zomato wants to understand customer purchasing behaviour and identify its most valuable customers.

Your task:

Generate a customer analytics report using a combination of CTEs, subqueries, joins and window functions.

Requirements:
1. Display customer ID, customer name and city.
2. Calculate each customer's total orders.
3. Calculate total amount spent by each customer.
4. Calculate average spending per order.
5. Find the customer's first and most recent order date.
6. Calculate the number of different restaurants visited by each customer.
7. Find customers who have placed more orders than the average orders per customer.
8. Identify customers who have never placed an order.
9. Rank customers based on their total spending within their respective cities.
10. Categorize customers:
    - 10 or more orders: Loyal Customer
    - 5–9 orders: Regular Customer
    - 1–4 orders: New Customer
    - 0 orders: Inactive Customer
11. Find the top 3 highest-spending customers from each city.
12. Display customers whose total spending is above the average customer spending.
SQL concepts to use:
- LEFT JOIN
- INNER JOIN
- CTE
- Multiple CTEs
- Correlated or non-correlated subqueries
- EXISTS / NOT EXISTS
- GROUP BY, HAVING
- COUNT(DISTINCT)
- SUM(), AVG(), MIN(), MAX()
- CASE WHEN
- DENSE_RANK(), ROW_NUMBER()
- PARTITION BY
- ORDER BY
Expected output structure:
Customer	City	Orders	Total Spending	Customer Category	City Rank
Amit	Pune	12	15000	Loyal	1
Neha	Mumbai	7	8500	Regular	1*
*/

WITH order_totals AS (

    -- STEP 1: Calculate revenue for each individual order
    SELECT
        o.order_id,
        o.customer_id,
        o.restaurant_id,
        o.order_date,
        o.order_status,

        COALESCE(
            SUM(oi.quantity * oi.item_price), 0
        ) AS order_revenue

    FROM orders o

    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id

    GROUP BY
        o.order_id,
        o.customer_id,
        o.restaurant_id,
        o.order_date,
        o.order_status
),

customer_summary AS (

    -- STEP 2: Calculate customer-wise performance
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,

        -- Total orders across all statuses
        COUNT(DISTINCT ot.order_id) AS total_orders,

        -- Delivered orders
        COUNT(
            DISTINCT CASE
                WHEN ot.order_status = 'Delivered'
                THEN ot.order_id
            END
        ) AS delivered_orders,

        -- Total spending from delivered orders
        COALESCE(
            SUM(
                CASE
                    WHEN ot.order_status = 'Delivered'
                    THEN ot.order_revenue
                    ELSE 0
                END
            ), 0
        ) AS total_spending,

        -- First and latest order date
        MIN(ot.order_date) AS first_order_date,
        MAX(ot.order_date) AS recent_order_date,

        -- Different restaurants visited
        COUNT(DISTINCT ot.restaurant_id) AS restaurants_visited

    FROM customers2 c

    LEFT JOIN order_totals ot
        ON c.customer_id = ot.customer_id

    GROUP BY
        c.customer_id,
        c.customer_name,
        c.city
),

customer_metrics AS (

    -- STEP 3: Calculate average spending per delivered order
    SELECT
        *,
        COALESCE(
            ROUND(
                total_spending / NULLIF(delivered_orders, 0),
                2
            ), 0
        ) AS average_order_spending

    FROM customer_summary
),

average_metrics AS (

    -- STEP 4: Calculate overall customer averages
    SELECT
        AVG(total_orders) AS avg_orders_per_customer,
        AVG(total_spending) AS avg_customer_spending

    FROM customer_metrics
),

high_order_customers AS (

    -- STEP 5: Find customers with above-average order counts
    SELECT
        customer_id

    FROM customer_metrics

    GROUP BY customer_id

    HAVING MAX(total_orders) > (
        SELECT avg_orders_per_customer
        FROM average_metrics
    )
),

high_spending_customers AS (

    -- STEP 6: Find customers spending above average
    SELECT
        customer_id

    FROM customer_metrics

    WHERE total_spending > (
        SELECT avg_customer_spending
        FROM average_metrics
    )
),

customer_analysis AS (

    -- STEP 7: Add customer category and activity flags
    SELECT
        cm.*,

        CASE
            WHEN cm.total_orders >= 10
                THEN 'Loyal Customer'

            WHEN cm.total_orders >= 5
                THEN 'Regular Customer'

            WHEN cm.total_orders >= 1
                THEN 'New Customer'

            ELSE 'Inactive Customer'
        END AS customer_category,

        CASE
            WHEN EXISTS (
                SELECT 1
                FROM high_order_customers hoc
                WHERE hoc.customer_id = cm.customer_id
            )
            THEN 'Yes'
            ELSE 'No'
        END AS above_average_orders,

        CASE
            WHEN EXISTS (
                SELECT 1
                FROM high_spending_customers hsc
                WHERE hsc.customer_id = cm.customer_id
            )
            THEN 'Yes'
            ELSE 'No'
        END AS above_average_spending,

        CASE
            WHEN NOT EXISTS (
                SELECT 1
                FROM orders o
                WHERE o.customer_id = cm.customer_id
            )
            THEN 'Never Ordered'
            ELSE 'Has Ordered'
        END AS order_activity

    FROM customer_metrics cm
),

ranked_customers AS (

    -- STEP 8: Rank customers within their respective cities
    SELECT
        *,

        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY total_spending DESC
        ) AS city_spending_rank,

        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY total_spending DESC, customer_id
        ) AS city_top3_position

    FROM customer_analysis
)

-- STEP 9: Generate final customer analytics report
SELECT
    customer_id,
    customer_name,
    city,
    total_orders,
    delivered_orders,
    total_spending,
    average_order_spending,
    first_order_date,
    recent_order_date,
    restaurants_visited,
    customer_category,
    above_average_orders,
    above_average_spending,
    order_activity,
    city_spending_rank,
    city_top3_position,

    CASE
        WHEN city_top3_position <= 3 THEN 'Top 3 Customer'
        ELSE 'Other Customer'
    END AS city_top3_status

FROM ranked_customers

ORDER BY
    city ASC,
    total_spending DESC,
    customer_id ASC;
    
    
# Question 3 – Monthly Sales, Revenue and Growth Analysis

/*
Business scenario:

Zomato's business intelligence team wants to analyse monthly revenue, order growth and restaurant performance.

Your task:

Create a monthly business performance report using SQL.

Requirements:
1. Extract year and month from order_date.
2. Calculate monthly total orders.
3. Calculate monthly revenue.
4. Calculate monthly average order value.
5. Calculate monthly successful and cancelled orders.
6. Calculate the percentage of successful orders.
7. Find monthly revenue generated by each restaurant.
8. Calculate month-over-month revenue growth percentage.
9. Compare each month's revenue with the previous month.
10. Find the highest-revenue month.
11. Identify restaurants whose monthly revenue is higher than the average monthly restaurant revenue.
12. Rank restaurants based on revenue for each month.
13. Display the top 3 restaurants in every month.
14. Filter records for a specific year using a date condition.
SQL concepts to use:
- DATE_FORMAT()
- YEAR(), MONTH()
- WHERE, BETWEEN
- JOIN
- GROUP BY
- HAVING
- CTE
- Subquery
- CASE WHEN
- SUM(), COUNT(), AVG()
- LAG()
- RANK(), DENSE_RANK()
- PARTITION BY
- NULLIF()
- ORDER BY
Expected output structure:
Month	Total Orders	Revenue	Previous Revenue	Growth %
January	100	50000	NULL	NULL
February	120	65000	50000	30%
March	140	78000	65000	20%
*/

USE zomato_practice_db;

WITH order_level AS (

    -- STEP 1: Calculate revenue for each order
    SELECT
        o.order_id,
        o.restaurant_id,
        o.order_date,
        o.order_status,

        YEAR(o.order_date) AS order_year,
        MONTH(o.order_date) AS order_month,
        DATE_FORMAT(o.order_date, '%Y-%m') AS month_label,

        COALESCE(
            SUM(
                CASE
                    WHEN o.order_status = 'Delivered'
                    THEN oi.quantity * oi.item_price
                    ELSE 0
                END
            ), 0
        ) AS order_revenue

    FROM orders o

    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id

    -- STEP 2: Filter a specific year
    WHERE o.order_date >= '2026-01-01'
      AND o.order_date < '2027-01-01'

    GROUP BY
        o.order_id,
        o.restaurant_id,
        o.order_date,
        o.order_status
),

monthly_summary AS (

    -- STEP 3: Calculate overall monthly business performance
    SELECT
        order_year,
        order_month,
        month_label,

        COUNT(DISTINCT order_id) AS total_orders,

        SUM(order_revenue) AS monthly_revenue,

        COUNT(
            DISTINCT CASE
                WHEN order_status = 'Delivered'
                THEN order_id
            END
        ) AS successful_orders,

        COUNT(
            DISTINCT CASE
                WHEN order_status = 'Cancelled'
                THEN order_id
            END
        ) AS cancelled_orders,

        ROUND(
            SUM(order_revenue) /
            NULLIF(
                COUNT(
                    DISTINCT CASE
                        WHEN order_status = 'Delivered'
                        THEN order_id
                    END
                ), 0
            ),
            2
        ) AS average_order_value,

        ROUND(
            100.0 *
            COUNT(
                DISTINCT CASE
                    WHEN order_status = 'Delivered'
                    THEN order_id
                END
            ) /
            NULLIF(COUNT(DISTINCT order_id), 0),
            2
        ) AS successful_order_percentage

    FROM order_level

    GROUP BY
        order_year,
        order_month,
        month_label
),

monthly_growth AS (

    -- STEP 4: Compare revenue with previous month
    SELECT
        *,

        LAG(monthly_revenue) OVER (
            ORDER BY order_year, order_month
        ) AS previous_month_revenue,

        ROUND(
            100.0 *
            (
                monthly_revenue -
                LAG(monthly_revenue) OVER (
                    ORDER BY order_year, order_month
                )
            ) /
            NULLIF(
                LAG(monthly_revenue) OVER (
                    ORDER BY order_year, order_month
                ), 0
            ),
            2
        ) AS revenue_growth_percentage,

        DENSE_RANK() OVER (
            ORDER BY monthly_revenue DESC
        ) AS highest_revenue_month_rank

    FROM monthly_summary
),

restaurant_monthly AS (

    -- STEP 5: Calculate restaurant-wise monthly revenue
    SELECT
        ol.order_year,
        ol.order_month,
        ol.month_label,
        ol.restaurant_id,

        COUNT(DISTINCT ol.order_id) AS restaurant_orders,

        SUM(ol.order_revenue) AS restaurant_monthly_revenue

    FROM order_level ol

    GROUP BY
        ol.order_year,
        ol.order_month,
        ol.month_label,
        ol.restaurant_id

    HAVING COUNT(DISTINCT ol.order_id) >= 1
),

average_restaurant_revenue AS (

    -- STEP 6: Calculate average monthly restaurant revenue
    SELECT
        AVG(restaurant_monthly_revenue)
            AS average_restaurant_revenue

    FROM restaurant_monthly
),

restaurant_ranking AS (

    -- STEP 7: Rank restaurants within each month
    SELECT
        rm.*,
        r.restaurant_name,
        r.city,
        r.rating,

        RANK() OVER (
            PARTITION BY rm.order_year, rm.order_month
            ORDER BY rm.restaurant_monthly_revenue DESC
        ) AS revenue_rank,

        ROW_NUMBER() OVER (
            PARTITION BY rm.order_year, rm.order_month
            ORDER BY
                rm.restaurant_monthly_revenue DESC,
                rm.restaurant_id
        ) AS top3_position,

        CASE
            WHEN rm.restaurant_monthly_revenue >
                 (
                     SELECT average_restaurant_revenue
                     FROM average_restaurant_revenue
                 )
            THEN 'Above Average'

            ELSE 'Below or Equal Average'
        END AS revenue_performance

    FROM restaurant_monthly rm

    INNER JOIN restaurants r
        ON rm.restaurant_id = r.restaurant_id
)

-- STEP 8: Final monthly business performance report
SELECT
    rr.month_label AS month,
    mg.total_orders,
    mg.monthly_revenue,
    mg.average_order_value,
    mg.successful_orders,
    mg.cancelled_orders,
    mg.successful_order_percentage,

    mg.previous_month_revenue,
    mg.revenue_growth_percentage,

    mg.highest_revenue_month_rank,

    rr.restaurant_id,
    rr.restaurant_name,
    rr.city,
    rr.rating,

    rr.restaurant_orders,
    rr.restaurant_monthly_revenue,

    rr.revenue_rank,
    rr.revenue_performance,

    rr.top3_position

FROM restaurant_ranking rr

INNER JOIN monthly_growth mg
    ON rr.order_year = mg.order_year
   AND rr.order_month = mg.order_month

-- Display top 3 restaurants in each month
WHERE rr.top3_position <= 3

ORDER BY
    rr.order_year,
    rr.order_month,
    rr.top3_position;
    
# Question 4 – Menu Item and Product Performance Analysis

/*
Business scenario:

Zomato wants to identify its best-selling food items, most profitable menu categories and underperforming products.

Your task:

Build a menu-item performance report using restaurants, menu_items, orders and order_items.

Requirements:
1. Display restaurant name, menu item name and category.
2. Calculate the total quantity sold for each menu item.
3. Calculate total revenue generated by each menu item.
4. Calculate the number of unique orders containing each item.
5. Calculate the average selling price.
6. Identify the highest-selling menu item in each category.
7. Find menu items that have never been ordered.
8. Find menu items whose sales quantity is above the average sales quantity of all menu items.
9. Rank menu items within each restaurant by revenue.
10. Find the top 3 menu items for each restaurant.
11. Calculate category-wise total revenue.
12. Identify categories contributing more than 20% of total revenue.
13. Categorize items based on sales quantity:
    - Above 100: Best Seller
    - 50–100: Good Seller
    - Below 50: Low Seller
SQL concepts to use:
- INNER JOIN, LEFT JOIN
- Multiple joins
- CTE
- Nested subqueries
- GROUP BY
- HAVING
- SUM(), COUNT(), AVG()
- COUNT(DISTINCT)
- CASE WHEN
- RANK(), ROW_NUMBER()
- PARTITION BY
- NOT EXISTS
- ORDER BY
Expected output structure:
Restaurant	Item	Category	Quantity Sold	Revenue	Rank
Restaurant A	Pizza	Fast Food	120	24000	1
Restaurant A	Burger	Fast Food	90	13500	2*/

USE zomato_practice_db;

WITH item_sales AS (

    -- STEP 1: Calculate sales for each menu item
    SELECT
        oi.menu_item_id,

        COUNT(DISTINCT o.order_id) AS unique_orders,

        SUM(oi.quantity) AS total_quantity_sold,

        SUM(oi.quantity * oi.item_price) AS total_revenue,

        ROUND(
            SUM(oi.quantity * oi.item_price) /
            NULLIF(SUM(oi.quantity), 0),
            2
        ) AS average_selling_price

    FROM order_items oi

    INNER JOIN orders o
        ON oi.order_id = o.order_id

    WHERE o.order_status = 'Delivered'

    GROUP BY oi.menu_item_id
),

item_metrics AS (

    -- STEP 2: Include every menu item, including items never ordered
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        mi.menu_item_id,
        mi.item_name,
        mi.category,
        mi.price AS menu_price,

        COALESCE(s.unique_orders, 0) AS unique_orders,

        COALESCE(s.total_quantity_sold, 0)
            AS total_quantity_sold,

        COALESCE(s.total_revenue, 0)
            AS total_revenue,

        COALESCE(s.average_selling_price, 0)
            AS average_selling_price,

        CASE
            WHEN NOT EXISTS (
                SELECT 1
                FROM order_items oi
                INNER JOIN orders o
                    ON oi.order_id = o.order_id
                WHERE oi.menu_item_id = mi.menu_item_id
                  AND o.order_status = 'Delivered'
            )
            THEN 'Never Ordered'
            ELSE 'Ordered'
        END AS order_status

    FROM menu_items mi

    INNER JOIN restaurants r
        ON mi.restaurant_id = r.restaurant_id

    LEFT JOIN item_sales s
        ON mi.menu_item_id = s.menu_item_id
),

average_sales AS (

    -- STEP 3: Calculate average quantity sold across all menu items
    SELECT
        AVG(total_quantity_sold) AS average_quantity_sold

    FROM item_metrics
),

category_revenue AS (

    -- STEP 4: Calculate category-wise revenue
    SELECT
        category,
        SUM(total_quantity_sold) AS category_quantity_sold,
        SUM(total_revenue) AS category_total_revenue

    FROM item_metrics

    GROUP BY category
),

high_revenue_categories AS (

    -- STEP 5: Identify categories contributing more than 20%
    SELECT
        category

    FROM category_revenue

    GROUP BY category

    HAVING SUM(category_total_revenue) > (

        SELECT
            SUM(total_revenue) * 0.20
        FROM item_metrics

    )
),

ranked_items AS (

    -- STEP 6: Rank items within restaurants and categories
    SELECT
        im.*,

        -- Rank by revenue within each restaurant
        RANK() OVER (
            PARTITION BY restaurant_id
            ORDER BY total_revenue DESC
        ) AS restaurant_revenue_rank,

        -- Unique position for selecting top 3 items
        ROW_NUMBER() OVER (
            PARTITION BY restaurant_id
            ORDER BY total_revenue DESC, menu_item_id
        ) AS top3_position,

        -- Highest-selling item within each category
        RANK() OVER (
            PARTITION BY category
            ORDER BY total_quantity_sold DESC
        ) AS category_quantity_rank,

        -- Compare item sales with overall average
        CASE
            WHEN total_quantity_sold > (
                SELECT average_quantity_sold
                FROM average_sales
            )
            THEN 'Above Average'
            ELSE 'Below or Equal Average'
        END AS sales_comparison,

        -- Categorise menu items by quantity sold
        CASE
            WHEN total_quantity_sold > 100
                THEN 'Best Seller'

            WHEN total_quantity_sold >= 50
                THEN 'Good Seller'

            ELSE 'Low Seller'
        END AS sales_category

    FROM item_metrics im
),

final_report AS (

    -- STEP 7: Combine item performance and category performance
    SELECT
        ri.*,

        cr.category_quantity_sold,
        cr.category_total_revenue,

        ROUND(
            100.0 * cr.category_total_revenue /
            NULLIF(
                (SELECT SUM(total_revenue) FROM item_metrics),
                0
            ),
            2
        ) AS category_revenue_percentage,

        CASE
            WHEN hrc.category IS NOT NULL
                THEN 'Above 20% Contribution'
            ELSE '20% or Below Contribution'
        END AS category_performance,

        CASE
            WHEN ri.category_quantity_rank = 1
                THEN 'Highest Selling in Category'
            ELSE 'Other Item'
        END AS highest_selling_status,

        CASE
            WHEN ri.top3_position <= 3
                THEN 'Top 3 Item'
            ELSE 'Other Item'
        END AS top3_status

    FROM ranked_items ri

    LEFT JOIN category_revenue cr
        ON ri.category = cr.category

    LEFT JOIN high_revenue_categories hrc
        ON ri.category = hrc.category
)

-- STEP 8: Final menu-item performance report
SELECT
    restaurant_name,
    item_name,
    category,
    menu_price,
    total_quantity_sold,
    total_revenue,
    unique_orders,
    average_selling_price,

    restaurant_revenue_rank,
    top3_position,
    top3_status,

    category_quantity_rank,
    highest_selling_status,

    category_quantity_sold,
    category_total_revenue,
    category_revenue_percentage,
    category_performance,

    sales_comparison,
    sales_category,
    order_status

FROM final_report

ORDER BY
    restaurant_name,
    restaurant_revenue_rank,
    item_name;
    
# Question 5 – Complete Zomato Business Intelligence Report
/*
Business scenario:

You are working as a Data Analyst at Zomato.

Management wants a complete business intelligence report covering customers, restaurants, orders, revenue, food items and delivery partners.

Your responsibility is to build a comprehensive SQL query using all six database tables.

Your task:

Create a business-level performance report that combines all major aspects of Zomato operations.

Requirements:
1. Display customer name, customer city and restaurant name.
2. Display order ID, order date and order status.
3. Display delivery partner name and delivery partner city.
4. Calculate the total items in each order.
5. Calculate the total revenue for each order.
6. Calculate the total orders handled by each delivery partner.
7. Calculate the total revenue generated by each restaurant.
8. Find the top 5 customers based on spending.
9. Find the top 5 restaurants based on revenue.
10. Find the highest-performing delivery partner based on completed orders.
11. Find customers who have ordered from more than 2 different restaurants.
12. Identify restaurants with revenue above the average restaurant revenue.
13. Calculate order-status percentages.
14. Rank restaurants within each city by revenue.
15. Identify the most popular food category.
16. Identify orders with no assigned delivery partner.
17. Find customers who have never ordered.
18. Create a business performance category using CASE WHEN.
19. Use CTEs to divide the analysis into logical stages.
20. Return the final report sorted by restaurant revenue.
SQL concepts to use:
- All six tables
- INNER JOIN
- LEFT JOIN
- Multiple-table joins
- WHERE
- GROUP BY
- HAVING
- Aggregate functions
- DISTINCT
- CTE and multiple CTEs
- Nested subqueries
- Correlated subqueries
- EXISTS / NOT EXISTS
- CASE WHEN
- Window functions
- RANK(), DENSE_RANK(), ROW_NUMBER()
- PARTITION BY
- ORDER BY
- LIMIT
- NULL handling
- Date functions
Expected output structure:
Restaurant	City	Total Orders	Revenue	Customers	Delivery Partners
Restaurant A	Pune	150	125000	80	12
Restaurant B	Mumbai	120	95000	65	10
*/

#Q5  1 1. Order-level operational report

USE zomato_practice_db;

WITH order_totals AS (
    SELECT
        o.order_id,
        COUNT(oi.order_item_id) AS total_item_lines,
        COALESCE(SUM(oi.quantity), 0) AS total_items,
        COALESCE(SUM(oi.quantity * oi.item_price), 0) AS order_revenue
    FROM orders o
    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id
),

partner_totals AS (
    SELECT
        dp.partner_id,
        dp.partner_name,
        COUNT(o.order_id) AS total_orders_handled,
        SUM(
            CASE
                WHEN o.order_status = 'Delivered' THEN 1
                ELSE 0
            END
        ) AS completed_orders
    FROM delivery_partners dp
    LEFT JOIN orders o
        ON dp.partner_id = o.partner_id
    GROUP BY dp.partner_id, dp.partner_name
)

SELECT
    o.order_id,
    o.order_date,
    o.order_status,

    c.customer_name,
    c.city AS customer_city,

    r.restaurant_name,
    r.city AS restaurant_city,

    dp.partner_name,
    dp.city AS delivery_partner_city,

    ot.total_items,
    ot.order_revenue,

    COALESCE(pt.total_orders_handled, 0) AS partner_total_orders,
    COALESCE(pt.completed_orders, 0) AS partner_completed_orders

FROM orders o

INNER JOIN customers2 c
    ON o.customer_id = c.customer_id

INNER JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id

LEFT JOIN delivery_partners dp
    ON o.partner_id = dp.partner_id

LEFT JOIN order_totals ot
    ON o.order_id = ot.order_id

LEFT JOIN partner_totals pt
    ON o.partner_id = pt.partner_id

ORDER BY o.order_date DESC, o.order_id;

#Q5   2  2. Main restaurant business performance report
WITH order_totals AS (
    SELECT
        o.order_id,
        o.restaurant_id,
        o.customer_id,
        o.partner_id,
        o.order_status,
        COALESCE(
            SUM(oi.quantity * oi.item_price), 0
        ) AS order_revenue
    FROM orders o
    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.restaurant_id,
        o.customer_id,
        o.partner_id,
        o.order_status
),

restaurant_summary AS (
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,

        COUNT(DISTINCT ot.order_id) AS total_orders,

        COALESCE(
            SUM(
                CASE
                    WHEN ot.order_status = 'Delivered'
                    THEN ot.order_revenue
                    ELSE 0
                END
            ), 0
        ) AS revenue,

        COUNT(DISTINCT ot.customer_id) AS total_customers,

        COUNT(DISTINCT ot.partner_id) AS delivery_partners,

        SUM(
            CASE WHEN ot.order_status = 'Delivered'
                 THEN 1 ELSE 0 END
        ) AS delivered_orders,

        SUM(
            CASE WHEN ot.order_status = 'Cancelled'
                 THEN 1 ELSE 0 END
        ) AS cancelled_orders

    FROM restaurants r
    LEFT JOIN order_totals ot
        ON r.restaurant_id = ot.restaurant_id
    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city
),

restaurant_metrics AS (
    SELECT
        *,
        AVG(revenue) OVER () AS average_restaurant_revenue,

        RANK() OVER (
            ORDER BY revenue DESC
        ) AS overall_revenue_rank,

        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY revenue DESC
        ) AS city_revenue_rank,

        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY revenue DESC, restaurant_id
        ) AS city_row_number

    FROM restaurant_summary
),

final_restaurant_report AS (
    SELECT
        *,
        CASE
            WHEN revenue >= average_restaurant_revenue * 1.5
                THEN 'Excellent Performer'
            WHEN revenue > average_restaurant_revenue
                THEN 'High Performer'
            WHEN revenue > 0
                THEN 'Average Performer'
            ELSE 'No Revenue'
        END AS business_performance_category,

        CASE
            WHEN revenue > average_restaurant_revenue
                THEN 'Above Average'
            ELSE 'Average or Below Average'
        END AS revenue_comparison

    FROM restaurant_metrics
)

SELECT
    restaurant_name AS Restaurant,
    city AS City,
    total_orders AS `Total Orders`,
    revenue AS Revenue,
    total_customers AS Customers,
    delivery_partners AS `Delivery Partners`,
    delivered_orders AS `Delivered Orders`,
    cancelled_orders AS `Cancelled Orders`,
    overall_revenue_rank AS `Overall Revenue Rank`,
    city_revenue_rank AS `City Revenue Rank`,
    business_performance_category AS `Performance Category`,
    revenue_comparison AS `Revenue Comparison`

FROM final_restaurant_report

ORDER BY revenue DESC
LIMIT 5;

#Q5 3 3. Customer spending and restaurant diversity report
WITH customer_order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.restaurant_id,
        o.order_status,
        COALESCE(
            SUM(oi.quantity * oi.item_price), 0
        ) AS order_revenue
    FROM orders o
    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.customer_id,
        o.restaurant_id,
        o.order_status
),

customer_summary AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.city,

        COUNT(DISTINCT cot.order_id) AS total_orders,

        COUNT(
            DISTINCT CASE
                WHEN cot.order_status = 'Delivered'
                THEN cot.restaurant_id
            END
        ) AS different_restaurants,

        COALESCE(
            SUM(
                CASE
                    WHEN cot.order_status = 'Delivered'
                    THEN cot.order_revenue
                    ELSE 0
                END
            ), 0
        ) AS total_spending

    FROM customers2 c
    LEFT JOIN customer_order_totals cot
        ON c.customer_id = cot.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name,
        c.city
),

ranked_customers AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_spending DESC
        ) AS spending_rank
    FROM customer_summary
)

SELECT
    customer_id,
    customer_name,
    city,
    total_orders,
    different_restaurants,
    total_spending,
    spending_rank,

    CASE
        WHEN total_spending >= 1000 THEN 'High Value Customer'
        WHEN total_spending > 0 THEN 'Regular Customer'
        ELSE 'Inactive Customer'
    END AS customer_category,

    CASE
        WHEN different_restaurants > 2
            THEN 'Ordered from More Than 2 Restaurants'
        ELSE 'Ordered from 2 or Fewer Restaurants'
    END AS restaurant_diversity

FROM ranked_customers

WHERE spending_rank <= 5
   OR different_restaurants > 2
   OR NOT EXISTS (
       SELECT 1
       FROM orders o
       WHERE o.customer_id = ranked_customers.customer_id
   )

ORDER BY total_spending DESC;

#Q5  4 4. Delivery partner performance report

WITH partner_summary AS (
    SELECT
        dp.partner_id,
        dp.partner_name,
        dp.city,

        COUNT(o.order_id) AS total_orders_handled,

        SUM(
            CASE
                WHEN o.order_status = 'Delivered'
                THEN 1 ELSE 0
            END
        ) AS completed_orders,

        SUM(
            CASE
                WHEN o.order_status = 'Cancelled'
                THEN 1 ELSE 0
            END
        ) AS cancelled_orders

    FROM delivery_partners dp
    LEFT JOIN orders o
        ON dp.partner_id = o.partner_id
    GROUP BY
        dp.partner_id,
        dp.partner_name,
        dp.city
),

ranked_partners AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY completed_orders DESC
        ) AS performance_rank
    FROM partner_summary
)

SELECT
    partner_id,
    partner_name,
    city,
    total_orders_handled,
    completed_orders,
    cancelled_orders,
    performance_rank,

    CASE
        WHEN completed_orders >= 5 THEN 'High Performer'
        WHEN completed_orders >= 1 THEN 'Active Performer'
        ELSE 'No Completed Orders'
    END AS partner_category

FROM ranked_partners

ORDER BY completed_orders DESC, partner_id
LIMIT 5;

#Q 5. Order status percentage report
WITH status_summary AS (
    SELECT
        order_status,
        COUNT(*) AS status_orders
    FROM orders
    GROUP BY order_status
),

total_summary AS (
    SELECT COUNT(*) AS total_orders
    FROM orders
)

SELECT
    ss.order_status,
    ss.status_orders,
    ts.total_orders,

    ROUND(
        ss.status_orders * 100.0 /
        NULLIF(ts.total_orders, 0),
        2
    ) AS status_percentage

FROM status_summary ss
CROSS JOIN total_summary ts

ORDER BY status_percentage DESC;

#Q5  6. Most popular food category

WITH category_summary AS (
    SELECT
        mi.category,

        SUM(oi.quantity) AS total_quantity_sold,

        SUM(
            oi.quantity * oi.item_price
        ) AS category_revenue,

        COUNT(DISTINCT oi.order_id) AS total_orders

    FROM menu_items mi

    INNER JOIN order_items oi
        ON mi.menu_item_id = oi.menu_item_id

    INNER JOIN orders o
        ON oi.order_id = o.order_id

    WHERE o.order_status = 'Delivered'

    GROUP BY mi.category
),

ranked_categories AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_quantity_sold DESC
        ) AS popularity_rank
    FROM category_summary
)

SELECT
    category,
    total_quantity_sold,
    category_revenue,
    total_orders,
    popularity_rank

FROM ranked_categories

ORDER BY total_quantity_sold DESC
LIMIT 5;

#Q5 7. Orders without an assigned delivery partner
SELECT
    o.order_id,
    o.order_date,
    o.order_status,
    c.customer_name,
    r.restaurant_name

FROM orders o

INNER JOIN customers2 c
    ON o.customer_id = c.customer_id

INNER JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id

LEFT JOIN delivery_partners dp
    ON o.partner_id = dp.partner_id

WHERE dp.partner_id IS NULL

ORDER BY o.order_date DESC;

#Q5  8. Customers who have never ordered

SELECT
    c.customer_id,
    c.customer_name,
    c.city

FROM customers2 c

WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

#Q5 9. Restaurants with revenue above average

WITH restaurant_revenue AS (
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,

        COALESCE(
            SUM(
                CASE
                    WHEN o.order_status = 'Delivered'
                    THEN oi.quantity * oi.item_price
                    ELSE 0
                END
            ), 0
        ) AS total_revenue

    FROM restaurants r

    LEFT JOIN orders o
        ON r.restaurant_id = o.restaurant_id

    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id

    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city
)

SELECT
    restaurant_id,
    restaurant_name,
    city,
    total_revenue

FROM restaurant_revenue

HAVING total_revenue > (
    SELECT AVG(total_revenue)
    FROM restaurant_revenue
)

ORDER BY total_revenue DESC;

/*
10. SQL concepts covered
SQL concept	Where it is used
All six tables	Order-level operational report
INNER JOIN	Customer, restaurant, menu item relationships
LEFT JOIN	Missing delivery partners and customers/restaurants without orders
WHERE	Delivered-order category analysis
GROUP BY	Restaurant, customer, partner and category summaries
HAVING	Above-average restaurant revenue
COUNT, SUM, AVG	Business metrics
COUNT(DISTINCT)	Unique customers, orders and partners
Multiple CTEs	All major reports
Nested subquery	Average restaurant revenue
Correlated subquery	Customer NOT EXISTS check
EXISTS / NOT EXISTS	Customer existence analysis
CASE WHEN	Performance categories
RANK()	Overall restaurant revenue
DENSE_RANK()	City, customer, partner and category rankings
ROW_NUMBER()	Restaurant ranking within city
PARTITION BY	City-wise restaurant ranking
ORDER BY	Sorting business results
LIMIT	Top five results
COALESCE, NULLIF	NULL handling and safe division
Date functions	Can be added to the order report using DATE(), YEAR() and MONTH()
*/




