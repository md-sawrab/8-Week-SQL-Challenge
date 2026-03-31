## Case Study #1: Danny’s Diner (8 Week SQL Challenge)

### 📌 Overview

This project is part of the **[#8WeekSQLChallenge](https://8weeksqlchallenge.com/)** created by Danny Ma.

Danny’s Diner is a small Japanese restaurant that sells 3 main items:
- Sushi 🍣
- Curry 🍛
- Ramen 🍜

The goal of this case study is to analyze customer behavior using SQL and help Danny understand:
- Customer spending patterns
- Visit frequency
- Favorite menu items
- Membership impact on purchases

---

### 🗂️ Dataset

The database consists of 3 tables:

#### 1. sales
Records all customer orders.

| customer_id | order_date | product_id |
|-------------|------------|------------|
| A           | 2021-01-01 | 1          |

---

#### 2. menu
Maps products to name and price.

| product_id | product_name | price |
|------------|--------------|-------|
| 1          | sushi        | 10    |
| 2          | curry        | 15    |
| 3          | ramen        | 12    |

---

#### 3. members
Customer membership join details.

| customer_id | join_date  |
|-------------|------------|
| A           | 2021-01-07 |
| B           | 2021-01-09 |

---

### 🎯 Business Questions

The case study answers the following questions:

1. Total amount spent by each customer  
2. Number of visit days per customer  
3. First item purchased by each customer  
4. Most purchased item overall  
5. Most popular item per customer  
6. First item after becoming a member  
7. Last item before membership  
8. Total items and spending before membership  
9. Customer reward points system  
10. Points with membership bonus rules  

---

### 🧠 Key SQL Concepts Used

- JOINs (INNER, LEFT)
- GROUP BY & Aggregations
- Window Functions (ROW_NUMBER, DENSE_RANK)
- CTEs (Common Table Expressions)
- CASE WHEN logic
- Date filtering & intervals

---

### 📊 Insights Summary

- Customers tend to spend more after joining the membership program  
- Ramen is the most frequently purchased item overall  
- Membership significantly changes ordering behavior  
- Early visits are crucial for customer retention analysis  

---

### 🚀 Author

**Md. Sawrab**  
SQL Practice Project based on 8 Week SQL Challenge

---

### 🔗 Reference

- https://8weeksqlchallenge.com/case-study-1/