# 🍣 Restaurant SQL Analysis

## 1. What is the total amount each customer spent at the restaurant?

```sql
SELECT s.customer_id, SUM(m.price) AS total_spent
FROM sales AS s
JOIN menu AS m
ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;
```

## 2. How many days has each customer visited the restaurant?
```sql
SELECT customer_id, COUNT(DISTINCT order_date)
FROM sales
GROUP BY customer_id;
```

## 3. What was the first item from the menu purchased by each customer?
```sql
WITH rnk AS(
    SELECT customer_id,
           order_date,
           product_id,
           DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY order_date) AS rn
    FROM sales		
)
SELECT r.customer_id,
       m.product_name
FROM rnk AS r
LEFT JOIN menu AS m
ON r.product_id = m.product_id
WHERE rn = 1
GROUP BY customer_id, r.product_id, m.product_name
ORDER BY customer_id, m.product_name;
```

## 4. What is the most purchased item on the menu and how many times was it purchased by all customers?
```sql
SELECT m.product_name, COUNT(s.product_id) AS cnt
FROM sales AS s
LEFT JOIN menu AS m
ON s.product_id = m.product_id
GROUP BY m.product_name 
ORDER BY cnt DESC
LIMIT 1;
```

## 5. Which item was the most popular for each customer?
```sql
WITH most_popular AS (
    SELECT 
        s.customer_id,
        m.product_name,
        s.product_id,
        COUNT(s.product_id) AS order_count
    FROM sales AS s
    JOIN menu AS m
        ON s.product_id = m.product_id
    GROUP BY s.customer_id, s.product_id, m.product_name
),

rnk AS (
    SELECT 
        customer_id, 
        product_id,
        product_name,
        order_count,
        DENSE_RANK() OVER(
            PARTITION BY customer_id 
            ORDER BY order_count DESC
        ) AS times
    FROM most_popular
)

SELECT customer_id, product_name, order_count
FROM rnk
WHERE times = 1
ORDER BY customer_id, product_name;
```

## 6. Which item was purchased first by the customer after they became a member?
```sql
WITH ranked AS (
    SELECT 
        s.customer_id,
        mb.join_date,
        s.order_date,
        m.product_name,
        ROW_NUMBER() OVER (
            PARTITION BY s.customer_id 
            ORDER BY s.order_date, s.product_id
        ) AS rn
    FROM sales AS s
    JOIN menu AS m 
        ON s.product_id = m.product_id
    JOIN members AS mb 
        ON s.customer_id = mb.customer_id
    WHERE s.order_date >= mb.join_date
)

SELECT 
    customer_id,
    join_date,
    order_date,
    product_name
FROM ranked
WHERE rn = 1
ORDER BY customer_id;
```

## 7. Which item was purchased just before the customer became a member?
```sql
WITH ranked AS (
    SELECT 
        s.customer_id,
        mb.join_date,
        s.order_date,
        m.product_name,
        RANK() OVER (
            PARTITION BY s.customer_id 
            ORDER BY s.order_date DESC
        ) AS rn
    FROM sales AS s
    JOIN menu AS m 
        ON s.product_id = m.product_id
    JOIN members AS mb 
        ON s.customer_id = mb.customer_id
    WHERE s.order_date < mb.join_date
)

SELECT 
    customer_id,
    join_date,
    order_date,
    product_name
FROM ranked
WHERE rn = 1
ORDER BY customer_id;
```

## 8. What is the total items and amount spent for each member before they became a member?
```sql
WITH ranked AS (
    SELECT 
        s.customer_id,
        mb.join_date,
        s.order_date,
        m.product_name,
        m.price
    FROM sales AS s
    JOIN menu AS m 
        ON s.product_id = m.product_id
    JOIN members AS mb 
        ON s.customer_id = mb.customer_id
    WHERE s.order_date < mb.join_date
)

SELECT 
    customer_id,
    COUNT(product_name),
    SUM(price)
FROM ranked
GROUP BY customer_id
ORDER BY customer_id;
```

## 9. If each $1 spent equates to 10 points and sushi has a 2x points multiplier - how many points would each customer have?
```sql
SELECT s.customer_id,
    SUM(
        CASE 
            WHEN m.product_name = 'sushi' THEN m.price * 20
            ELSE m.price * 10
        END
    ) AS total_points
FROM sales AS s
JOIN menu AS m
ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY s.customer_id;
```

## 10. In the first week after a customer joins the program (including their join date) they earn 2x points on all items, not just sushi - how many points do customer A and B have at the end of January?
```sql
WITH base AS (
    SELECT 
        s.customer_id,
        s.order_date,
        s.product_id,
        m.price,
        mb.join_date
    FROM sales s
    JOIN menu m
        ON s.product_id = m.product_id
    JOIN members mb
        ON s.customer_id = mb.customer_id
    WHERE s.order_date <= '2021-01-31'
)

SELECT 
    customer_id,
    SUM(
        CASE 
            WHEN order_date BETWEEN join_date 
                 AND join_date + INTERVAL '6 day'
                THEN price * 20
            ELSE price * 10
        END
    ) AS total_points
FROM base
GROUP BY customer_id
ORDER BY customer_id;
```

## Bonus: Membership Flag
```sql
SELECT 
    s.customer_id,
    s.order_date,
    m.product_name,
    m.price,
    CASE 
        WHEN order_date >= join_date THEN 'Y'
        ELSE 'N'
    END AS member
FROM sales AS s
JOIN menu AS m
ON s.product_id = m.product_id
LEFT JOIN members AS mem
ON s.customer_id = mem.customer_id
ORDER BY s.customer_id, s.order_date, m.product_name;
```

## Bonus: Ranking for Members Only
```sql
WITH members AS (
    SELECT 
        s.customer_id,
        s.order_date,
        m.product_name,
        m.price,
        CASE 
            WHEN order_date >= join_date THEN 'Y'
            ELSE 'N'
        END AS member
    FROM sales AS s
    JOIN menu AS m
    ON s.product_id = m.product_id
    LEFT JOIN members AS mem
    ON s.customer_id = mem.customer_id
)

SELECT 
    customer_id,
    order_date,
    product_name,
    price,
    member,
    CASE 
        WHEN member = 'N' THEN NULL
        ELSE DENSE_RANK() OVER(
            PARTITION BY customer_id, member 
            ORDER BY order_date
        )
    END AS ranking
FROM members;
```