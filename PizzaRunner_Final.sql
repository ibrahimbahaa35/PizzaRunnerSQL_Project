CREATE DATABASE pizza_runner;

-- 1. Creating the table of runners
CREATE TABLE runner (
    runner_id INT PRIMARY KEY,
    registration_date DATE
);

-- 2. Creating the table of pizza names
CREATE TABLE pizza_names (
    pizza_id INT PRIMARY KEY,
    pizza_name VARCHAR(255)
);

-- 3. Creating the table of pizza toppings
CREATE TABLE pizza_topings (
    topping_id INT PRIMARY KEY,
    topping_name VARCHAR(255)
);

-- 4. Creating the table of pizza recipes
CREATE TABLE pizza_recipes (
    pizza_id INT,
    toppings INT,
    CONSTRAINT pizza_id_recip FOREIGN KEY (pizza_id) REFERENCES pizza_names(pizza_id),
    CONSTRAINT topping_id_recip FOREIGN KEY (toppings) REFERENCES pizza_topings(topping_id)
);

-- 5. Creating the table of runner orders
CREATE TABLE runner_orders (
    order_id INT PRIMARY KEY,
    runner_id INT,
    pickup_time DATETIME2,
    distance NUMERIC(4,1),
    duration INT,
    cancellation VARCHAR(255),
    CONSTRAINT runner_order_fk FOREIGN KEY (runner_id) REFERENCES runner(runner_id)
);

-- 6. Creating the table of customer orders
CREATE TABLE customer_orders (
    order_id INT,
    customer_id INT,
    pizza_id INT,
    exclusions INT,
    extras INT,
    order_time DATETIME2,
    CONSTRAINT customer_pizza_fk FOREIGN KEY (pizza_id) REFERENCES pizza_names(pizza_id),
    CONSTRAINT order_customer_fk FOREIGN KEY (order_id) REFERENCES runner_orders(order_id)
);


-- THE SECTION OF INSERTION



INSERT INTO runner (runner_id, registration_date)
VALUES
    (1, '2021-01-01'),
    (2, '2021-01-03'),
    (3, '2021-01-08'),
    (4, '2021-01-15');


INSERT INTO pizza_names (pizza_id, pizza_name)
VALUES
    (1, 'Meat Lovers'),
    (2, 'Vegetarian');


INSERT INTO pizza_topings (topping_id, topping_name)
VALUES
    (1, 'Bacon'),
    (2, 'BBQ Sauce'),
    (3, 'Beef'),
    (4, 'Cheese'),
    (5, 'Chicken'),
    (6, 'Mushrooms'),
    (7, 'Onions'),
    (8, 'Pepperoni'),
    (9, 'Peppers'),
    (10, 'Salami'),
    (11, 'Tomatoes'),
    (12, 'Tomato Sauce');


INSERT INTO pizza_recipes (pizza_id, toppings)
VALUES
    (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 8), (1, 10),
    (2, 4), (2, 6), (2, 7), (2, 9), (2, 11), (2, 12);


INSERT INTO runner_orders (order_id, runner_id, pickup_time, distance, duration, cancellation)
VALUES
    (1, 1, '2021-01-01 18:15:34', 20.0, 32, NULL),
    (2, 1, '2021-01-01 19:10:54', 20.0, 27, NULL),
    (3, 1, '2021-01-03 00:12:37', 13.4, 20, NULL),
    (4, 2, '2021-01-04 13:53:03', 23.4, 40, NULL),
    (5, 3, '2021-01-08 21:10:57', 10.0, 15, NULL),
    (6, 3, NULL, NULL, NULL, 'Restaurant Cancellation'),
    (7, 2, '2020-01-08 21:30:45', 25.0, 25, NULL),
    (8, 2, '2020-01-10 00:15:02', 23.4, 15, NULL),
    (9, 2, NULL, NULL, NULL, 'Customer Cancellation'),
    (10, 1, '2020-01-11 18:50:20', 10.0, 10, NULL);


INSERT INTO customer_orders (order_id, customer_id, pizza_id, exclusions, extras, order_time)
VALUES
    (1, 101, 1, NULL, NULL, '2021-01-01 18:05:02'),
    (2, 101, 1, NULL, NULL, '2021-01-01 19:00:52'),
    (3, 102, 1, NULL, NULL, '2021-01-02 23:51:23'),
    (3, 102, 2, NULL, NULL, '2021-01-02 23:51:23'),
    (4, 103, 1, 4, NULL, '2021-01-04 13:23:46'),
    (4, 103, 1, 4, NULL, '2021-01-04 13:23:46'),
    (4, 103, 2, 4, NULL, '2021-01-04 13:23:46'),
    (5, 104, 1, NULL, 1, '2021-01-08 21:00:29'),
    (6, 101, 2, NULL, NULL, '2021-01-08 21:03:13'),
    (7, 105, 2, NULL, 1, '2021-01-08 21:20:29'),
    (8, 102, 1, NULL, NULL, '2021-01-09 23:54:33'),
    (9, 103, 1, 4, 1, '2021-01-10 11:22:59'),
    (9, 103, 1, NULL, 5, '2021-01-10 11:22:59'),
    (10, 104, 1, NULL, NULL, '2021-01-11 18:34:49'),
    (10, 104, 1, 2, 1, '2021-01-11 18:34:49'),
    (10, 104, 1, 6, 4, '2021-01-11 18:34:49');


UPDATE runner_orders
SET pickup_time = DATEADD(YEAR, 1, pickup_time)
WHERE YEAR(pickup_time) = 2020;



--Questions for pizza metrics

--Question 1: How many pizzas are ordered ?
SELECT COUNT(pizza_id) AS 'Number Of Orders'
FROM customer_orders;

/*
Number of total orders in this restaurant: 16 orders
*/

--Question 2: How many unique customer orders were made ?
SELECT COUNT(DISTINCT(order_id)) AS 'Number of unique orders'
FROM customer_orders;

/*
Number of total unique orders in this restaurant: 10 orders
*/

--Question 3: How many successful orders were delivered by each runner?
SELECT runner_id, COUNT(order_id) AS 'Number of successful orders'
FROM runner_orders
WHERE cancellation IS NULL
GROUP BY runner_id;

/*
The runner whose id is 1 has the most successsful orders and is the most reliable runner in the restaurant and runner 2 and 3
has cancellation not caused by runner mistakes but due to the customer and restaurant
*/

--Question 4: How many of each type of pizza was delivered?

SELECT pizza_names.pizza_name, COUNT(customer_orders.order_id) AS 'Number of orders'
FROM pizza_names JOIN customer_orders
ON pizza_names.pizza_id = customer_orders.pizza_id
JOIN runner_orders ON runner_orders.order_id = customer_orders.order_id
WHERE runner_orders.cancellation IS NULL
GROUP BY pizza_names.pizza_name;

/*
Meat lovers is the pizza that has the most popularity between customers in this restaurant (the best saler)
*/

--Question 5: How many Vegetarian and Meatlovers were ordered by each customer?

SELECT customer_orders.customer_id AS 'Customer', SUM(CASE WHEN pizza_names.pizza_name = 'Meat Lovers' THEN 1 END) AS 'Meat Lovers Count',
SUM(CASE WHEN pizza_names.pizza_name = 'Vegetarian' THEN 1 END) AS 'Vegetarian Count'
FROM pizza_names JOIN customer_orders
ON customer_orders.pizza_id = pizza_names.pizza_id
GROUP BY customer_orders.customer_id;

/*
Around 80% of customers consider the meatlover pizza is the favourite pizza for them 
*/

--Question 6: What was the maximum number of pizzas delivered in a single order?
SELECT TOP 1 runner_orders.order_id AS 'Order', COUNT(customer_orders.order_id) AS 'Number of pizzas'
FROM runner_orders JOIN customer_orders
ON runner_orders.order_id = customer_orders.order_id
WHERE runner_orders.cancellation IS NULL
GROUP BY runner_orders.order_id
ORDER BY COUNT(customer_orders.order_id) DESC;


/*
Maximum amount of orders till now is 3 
*/

-- Question 7: For each customer, how many delivered pizzas had at least 1 change and how many had no changes?
SELECT customer_orders.customer_id AS 'Customer', COUNT(customer_orders.pizza_id) AS 'Number of pizzas'
FROM customer_orders JOIN runner_orders
ON customer_orders.order_id = runner_orders.order_id
WHERE runner_orders.cancellation IS NULL AND (customer_orders.exclusions IS NOT NULL OR customer_orders.extras IS NOT NULL) --at least one changes
GROUP BY customer_orders.customer_id;

SELECT customer_orders.customer_id AS 'Customer', COUNT(customer_orders.pizza_id) AS 'Number of pizzas'
FROM customer_orders JOIN runner_orders
ON customer_orders.order_id = runner_orders.order_id
WHERE runner_orders.cancellation IS NULL AND (customer_orders.exclusions IS NULL AND customer_orders.extras IS NULL) --no changes
GROUP BY customer_orders.customer_id;

/*
Orders with no changes is a little bit higher than ones with changes
*/

--Question 8: How many pizzas were delivered that had both exclusions and extras?
SELECT COUNT(customer_orders.pizza_id) AS 'Number of delivered pizzas'
FROM customer_orders JOIN runner_orders
ON customer_orders.order_id = runner_orders.order_id
WHERE runner_orders.cancellation IS NULL AND (customer_orders.exclusions IS NOT NULL AND customer_orders.extras IS NOT NULL);

/*
Just 2 orders have both exclusions and extras and this is a few percentage of the total orders
*/

--Question 9: What was the total volume of pizzas ordered for each hour of the day?
SELECT 
    DATEPART(HOUR, order_time) AS [Hour],
    COUNT(pizza_id) AS [Total number of pizzas]
FROM customer_orders
GROUP BY DATEPART(HOUR, order_time)
ORDER BY [Hour];

/*
Order volume increases at sunset time (6:00 pm)
*/

--Question 10: What was the volume of orders for each day of the week?
SELECT 
    DATENAME(WEEKDAY, order_time) AS [Week Day],
    COUNT(DISTINCT order_id) AS [Total number of orders]
FROM customer_orders
GROUP BY DATENAME(WEEKDAY, order_time), DATEPART(WEEKDAY, order_time);
/*
Friday is the most heavy order day
*/

--Questions for runner and customer experience

--Question 1: How many runners signed up for each 1 week period?
SELECT COUNT(runner_id) AS 'Number of runners', DATEADD(
        DAY, 
        (DATEDIFF(DAY, '2021-01-01', registration_date) / 7) * 7, 
        '2021-01-01'
    ) AS week_start
FROM runner
GROUP BY DATEADD(
        DAY, 
        (DATEDIFF(DAY, '2021-01-01', registration_date) / 7) * 7, 
        '2021-01-01'
    )
ORDER BY week_start;

/*
In the first days of the month, most runners are registered in this restaurant
*/

--Question 2: What was the average time in minutes it took for each runner to arrive at the Pizza Runner HQ to pickup the order?

--Creating the CTE of unique orders
WITH unique_orders AS (
    SELECT DISTINCT order_id, order_time
    FROM customer_orders
)
SELECT 
    runner_orders.runner_id AS [Runner], 
    AVG(DATEDIFF(MINUTE, unique_orders.order_time, runner_orders.pickup_time)) AS [Average time]
FROM unique_orders 
JOIN runner_orders
    ON unique_orders.order_id = runner_orders.order_id
WHERE runner_orders.pickup_time IS NOT NULL
GROUP BY runner_orders.runner_id
ORDER BY AVG(DATEDIFF(MINUTE, unique_orders.order_time, runner_orders.pickup_time));

/*
The third runner has the fastest pickup ordering in this restaurant and averages just ten minutes per pickup.
*/

--Question 3: Is there any relationship between the number of pizzas and how long the order takes to prepare?
SELECT customer_orders.order_id AS 'Order', COUNT(customer_orders.pizza_id) AS 'Amount of pizzas', DATEDIFF(MINUTE, customer_orders.order_time, runner_orders.pickup_time) AS 'Duration'
FROM customer_orders JOIN runner_orders
ON customer_orders.order_id = runner_orders.order_id
WHERE runner_orders.pickup_time IS NOT NULL
GROUP BY customer_orders.order_id, customer_orders.order_time, runner_orders.pickup_time;

/*
There is a moderate relationship between the number of pizzas and the time from ordering to picking time 
because may one pizza take a long time because of the preparation or the runner arrival and may many number of pizzas take a short 
time to be picked up because may all pizzas are prepared but the most time ordering of pizzas have a relationship with number of pizzas
*/

--Question 4: What was the average distance travelled for each customer?
WITH unique_orders AS (
    SELECT DISTINCT 
        order_id, 
        customer_id
    FROM customer_orders
)

SELECT unique_orders.customer_id AS 'Customer', AVG(runner_orders.distance) AS 'Average Distance'
FROM unique_orders JOIN runner_orders
ON unique_orders.order_id = runner_orders.order_id
WHERE runner_orders.cancellation IS NULL
GROUP BY unique_orders.customer_id;

/*
Customer 105 has the longest distance of delivery arrival 
*/

--Question 5: What was the difference between the longest and shortest delivery times for all orders?
SELECT MAX(duration) - MIN(duration)
FROM runner_orders;

/*
The difference is about 30 minutes between the longest and shortest delivery times and this confirms that the order delaying is a bit low 
*/

--Question 6: What was the average speed for each runner for each delivery?
SELECT runner_id AS 'Runner', AVG(distance / duration) AS 'Average Speed'
FROM runner_orders
GROUP BY runner_id;

/*
The runner 2 has the fastest delivery in this restaurant reaching 1.05 km/min 
*/

--Question 7: What is the successful delivery percentage for each runner?
SELECT runner_id AS [Runner], SUM(CASE WHEN cancellation IS NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS [Successful Order Percentage]
FROM runner_orders
GROUP BY runner_id;

/*
The first runner has a 100% successful orders percentage and he is the most reliable runner and the 3rd runner
has a little luck in this restaurant because the failures are comes from the customer and the restaurant not the runner mistake
*/

--Section of ingredients optimization
--Question 1: What are the standard ingredients for each pizza?
SELECT pizza_names.pizza_name, pizza_topings.topping_name
FROM pizza_names 
JOIN pizza_recipes 
    ON pizza_names.pizza_id = pizza_recipes.pizza_id
JOIN pizza_topings 
    ON pizza_recipes.toppings = pizza_topings.topping_id;

/*
Meat Lovers:	Bacon, BBQ Sauce, Beef, Cheese, Chicken, Mushrooms, Pepperoni, Salami
Vegetarian:	Cheese, Mushrooms, Onions, Peppers, Tomato Sauce, Tomatoes
*/

--Question 2: What was the most commonly added extra?
SELECT TOP 1 pizza_topings.topping_name AS 'Topping', COUNT(customer_orders.extras) AS 'Number of extras'
FROM customer_orders JOIN pizza_topings 
ON customer_orders.extras = pizza_topings.topping_id
GROUP BY pizza_topings.topping_name
ORDER BY COUNT(customer_orders.extras) DESC;

/*
The bacon is the most added extras in pizza orders and clarifies that the bacon has a high quality and is distinguished in this restaurant
*/

--Question 3: What was the most common exclusion?
SELECT TOP 1 pizza_topings.topping_name AS 'Topping', COUNT(customer_orders.exclusions) AS 'Number of exclusions'
FROM pizza_topings JOIN customer_orders
ON pizza_topings.topping_id = customer_orders.exclusions
GROUP BY pizza_topings.topping_name
ORDER BY COUNT(customer_orders.exclusions) DESC;

/*
Unfortunately, the cheese was the most ingredient excluded from orders and the restaurant need to improve the quality of this ingredient
*/

--Question 4: Generate an order item for each record in the customers_orders table in the format
SELECT 
    co.order_id,
    CASE 
        WHEN co.exclusions IS NOT NULL AND co.extras IS NOT NULL 
            THEN pn.pizza_name + ' - Exclude ' + exc.topping_name + ' - Extra ' + ex.topping_name
        WHEN co.exclusions IS NOT NULL 
            THEN pn.pizza_name + ' - Exclude ' + exc.topping_name
        WHEN co.extras IS NOT NULL 
            THEN pn.pizza_name + ' - Extra ' + ex.topping_name
        ELSE pn.pizza_name
    END AS order_status
FROM customer_orders AS co
JOIN pizza_names AS pn 
    ON co.pizza_id = pn.pizza_id
LEFT JOIN pizza_topings AS exc 
    ON co.exclusions = exc.topping_id
LEFT JOIN pizza_topings AS ex 
    ON co.extras = ex.topping_id;

--Question 5: What is the total quantity of each ingredient used in all delivered pizzas sorted by most frequent first?
SELECT pt.topping_name AS 'Pizza Topping', COUNT(*) AS 'Total Amount'
FROM customer_orders co JOIN runner_orders ro
ON co.order_id = ro.order_id
JOIN pizza_recipes pr
ON co.pizza_id = pr.pizza_id
JOIN pizza_topings pt
ON pr.toppings = pt.topping_id
WHERE ro.cancellation IS NULL AND (co.exclusions IS NULL OR pr.toppings <> co.exclusions)
GROUP BY pt.topping_name
ORDER BY COUNT(*) DESC;

/* 
Mashrooms is the most consuming ingredient in this restaurant 
*/

--Section D: Pricing 
--Question 1: If a Meat Lovers pizza costs $12 and Vegetarian costs $10 and there were no charges for changes - how much money has Pizza Runner made so far if there are no delivery fees?
SELECT COUNT(*) AS 'Total Quantity', SUM(CASE WHEN co.pizza_id = 1 THEN 12 ELSE 10 END) AS 'Total Cost'
FROM runner_orders ro JOIN customer_orders co
ON ro.order_id = co.order_id
WHERE ro.cancellation IS NULL 
AND NOT (co.order_id = 10 AND ISNULL(co.exclusions, 0) = 6 AND ISNULL(co.extras, 0) = 4); --because there are 2 rows has the same modifications for the same pizza order
 /*
 The total revenue for the pizza runner is $138
 */

--Question 2: What if there was an additional $1 charge for any pizza extras? (Add cheese is $1 extra)
WITH total_cost_detail AS (
    SELECT 
        COUNT(*) AS 'Total Quantity', 
        SUM(CASE WHEN co.pizza_id = 1 THEN 12 ELSE 10 END) AS total_cost
    FROM runner_orders ro 
    JOIN customer_orders co
        ON ro.order_id = co.order_id
    WHERE ro.cancellation IS NULL 
      AND NOT (co.order_id = 10 AND ISNULL(co.exclusions, 0) = 6 AND ISNULL(co.extras, 0) = 4)
),
extra_charges AS (
    SELECT 
        COUNT(co.extras) AS total_extras
    FROM customer_orders co 
    JOIN runner_orders ro
        ON co.order_id = ro.order_id
    WHERE ro.cancellation IS NULL
)
SELECT 
    total_cost_detail.total_cost AS 'Total Cost Before Addition',
    total_cost_detail.total_cost + extra_charges.total_extras AS 'Total Cost After Addition'
FROM total_cost_detail 
CROSS JOIN extra_charges;

 /*
 The total revenue for the pizza runner after the additional extra costs is $142
 */
