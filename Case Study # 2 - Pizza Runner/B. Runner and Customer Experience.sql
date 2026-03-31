-- How many runners signed up for each 1 week period? (week starts from 2021-01-01)

SELECT 
	EXTRACT(WEEK FROM registration_date) AS week_of_registration,
	COUNT(runner_id) AS no_of_runners
FROM runners
GROUP BY EXTRACT(WEEK FROM registration_date);

-- What was the average time (in minutes) it took for each runner to arrive at the Pizza Runner HQ to pick up the order?

SELECT 
  r.runner_id,
  AVG(EXTRACT(EPOCH FROM (r.pickup_time::timestamp - c.order_time)) / 60) AS minutes_diff
FROM runner_orders AS r
JOIN customer_orders AS c
USING(order_id)
WHERE r.pickup_time IS NOT NULL
GROUP BY r.runner_id;
Select * from runner_orders;

-- Is there any relationship between the number of pizzas and how long the order takes to prepare?

-- What was the average distance travelled for each customer?

-- What was the difference between the longest and shortest delivery times for all orders?

-- What was the average speed for each runner for each delivery?
-- Do you notice any trend in these values?

-- What is the successful delivery percentage for each runner?

