-- How many pizzas were ordered?

SELECT COUNT(order_id) AS total_order
FROM customer_orders;

-- How many unique customer orders were made?

SELECT COUNT(DISTINCT order_id) AS unique_order
FROM customer_orders;

-- How many successful orders were delivered by each runner?

SELECT runner_id, COUNT(order_id) AS total_order
FROM runner_orders
WHERE distance IS NOT NULL
GROUP BY runner_id
ORDER BY runner_id;

-- How many of each type of pizza was delivered?

SELECT pizza_name,COUNT(pizza_id)
FROM customer_orders AS c
JOIN runner_orders AS r
USING(order_id)
JOIN pizza_names AS p
USING(pizza_id)
WHERE distance IS NOT NULL
GROUP BY pizza_name;

SELECT * FROM customer_orders;
SELECT * FROM runner_orders;

-- How many Vegetarian and Meatlovers were ordered by each customer?

SELECT customer_id,pizza_name,COUNT(order_id) AS total
FROM customer_orders AS c
JOIN pizza_names AS p
USING(pizza_id)
GROUP BY customer_id, pizza_name
ORDER BY customer_id;

-- What was the maximum number of pizzas delivered in a single order?

WITH count_ AS (
SELECT customer_id,order_id, COUNT(order_id) AS ma
FROM customer_orders
GROUP BY order_id, customer_id
ORDER BY order_id,customer_id
)

SELECT customer_id,order_id, MAX(ma) AS maximum
FROM count_
GROUP BY customer_id,order_id
ORDER BY maximum DESC
LIMIT 1;

-- For each customer, how many delivered pizzas had at least 1 change and how many had no changes?




-- How many pizzas were delivered that had both exclusions and extras?

SELECT customer_id,
	SUM(
		CASE WHEN exclusions IS NOT NULL AND extras IS NOT NULL THEN 1
		ELSE 0
	END) AS pizza_count
FROM customer_orders AS c
JOIN runner_orders AS r
USING(order_id)
WHERE pickup_time IS NULL OR exclusions IS NOT NULL OR extras IS NOT NULL
GROUP BY customer_id;

-- What was the total volume of pizzas ordered for each hour of the day?

SELECT * FROM customer_orders;
SELECT * FROM runner_orders;

-- What was the volume of orders for each day of the week?

