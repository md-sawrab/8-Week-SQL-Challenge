DROP TABLE IF EXISTS customer_orders_temp

CREATE TEMPORARY TABLE customer_orders_temp AS
SELECT order_id,
       customer_id,
       pizza_id,
       CASE
           WHEN exclusions = '' THEN NULL
           WHEN exclusions = 'null' THEN NULL
           ELSE exclusions
       END AS exclusions,
       CASE
           WHEN extras = '' THEN NULL
           WHEN extras = 'null' THEN NULL
           ELSE extras
       END AS extras,
       order_time
FROM customer_orders;

SELECT * FROM customer_orders_temp;

UPDATE customer_orders c
SET
  exclusions = t.exclusions,
  extras = t.extras
FROM customer_orders_temp t
WHERE c.order_id = t.order_id
  AND c.customer_id = t.customer_id
  AND c.pizza_id = t.pizza_id
  AND c.order_time = t.order_time;


DROP TABLE IF EXISTS runner_orders_temp

CREATE TEMP TABLE runner_orders_temp AS
SELECT 
  order_id, 
  runner_id,  

  CASE
    WHEN pickup_time IS NULL OR TRIM(pickup_time) ILIKE 'null' THEN NULL
    ELSE pickup_time
  END AS pickup_time,

  CASE
    WHEN distance IS NULL OR TRIM(distance) ILIKE 'null' THEN NULL
    ELSE TRIM(REPLACE(distance, 'km', ''))
  END AS distance,

  CASE
    WHEN duration IS NULL OR TRIM(duration) ILIKE 'null' THEN NULL
    ELSE TRIM(
      REPLACE(REPLACE(REPLACE(duration, 'minutes', ''), 'minute', ''), 'mins', '')
    )
  END AS duration,

  CASE
    WHEN cancellation IS NULL OR TRIM(cancellation) ILIKE 'null' OR cancellation = ' '  THEN NULL
    ELSE cancellation
  END AS cancellation

FROM runner_orders;

SELECT * FROM runner_orders_temp;

ALTER TABLE runner_orders_temp
ALTER COLUMN pickup_time TYPE TIMESTAMP
USING NULLIF(TRIM(pickup_time), '')::TIMESTAMP;

ALTER TABLE runner_orders_temp
ALTER COLUMN distance TYPE DOUBLE PRECISION
USING NULLIF(TRIM(distance), '')::DOUBLE PRECISION;

ALTER TABLE runner_orders_temp
ALTER COLUMN duration TYPE INTEGER
USING NULLIF(TRIM(duration), '')::INTEGER;


UPDATE runner_orders
SET
    pickup_time = t.pickup_time,
    distance = t.distance,
    duration = t.duration
FROM runner_orders_temp t
WHERE runner_orders.order_id = t.order_id;
