# 🍕 Pizza Runner – SQL Case Study

A SQL Server project that models a pizza delivery business (**Pizza Runner**) and answers business questions about orders, runners, customer experience, ingredients, and pricing.

---

## 📌 Table of Contents

- [Project Overview](#-project-overview)
- [Tech Stack](#-tech-stack)
- [Database Schema](#-database-schema)
- [Entity Relationship Diagram](#-entity-relationship-diagram)
- [Sample Data](#-sample-data)
- [Analysis Sections & Questions](#-analysis-sections--questions)
- [Key Insights](#-key-insights)
- [SQL Concepts Used](#-sql-concepts-used)
- [Project Structure](#-project-structure)

---

## 📖 Project Overview

Pizza Runner is a fictional pizza delivery service. This project:

1. Creates the `pizza_runner` database and its six tables.
2. Loads sample data for runners, pizzas, toppings, recipes, and orders.
3. Cleans a data issue (some pickup dates were entered as 2020 instead of 2021).
4. Answers **30+ business questions** grouped into four analysis sections.

Every query includes a short written conclusion in the SQL file's comments.

---



## 🛠 Tech Stack

| Tool | Purpose |
|------|---------|
| **Microsoft SQL Server (T-SQL)** | Database engine |
| **SQL Server Management Studio (SSMS)** | Query editor and result viewer |

---

## 🗄 Database Schema

| Table | Description | Key Columns |
|-------|-------------|-------------|
| `runner` | Delivery runners | `runner_id` (PK), `registration_date` |
| `pizza_names` | Pizza menu | `pizza_id` (PK), `pizza_name` |
| `pizza_topings` | Topping list | `topping_id` (PK), `topping_name` |
| `pizza_recipes` | Toppings used in each pizza | `pizza_id` (FK), `toppings` (FK) |
| `runner_orders` | Delivery details per order | `order_id` (PK), `runner_id` (FK), `pickup_time`, `distance`, `duration`, `cancellation` |
| `customer_orders` | Pizzas ordered by customers | `order_id` (FK), `customer_id`, `pizza_id` (FK), `exclusions`, `extras`, `order_time` |

> **Note:** the topping table is named `pizza_topings` (spelled as in the script).

---

## 🔗 Entity Relationship Diagram

```mermaid
erDiagram
    runner ||--o{ runner_orders : delivers
    runner_orders ||--o{ customer_orders : contains
    pizza_names ||--o{ customer_orders : "ordered as"
    pizza_names ||--o{ pizza_recipes : has
    pizza_topings ||--o{ pizza_recipes : "used in"

    runner {
        int runner_id PK
        date registration_date
    }
    pizza_names {
        int pizza_id PK
        varchar pizza_name
    }
    pizza_topings {
        int topping_id PK
        varchar topping_name
    }
    pizza_recipes {
        int pizza_id FK
        int toppings FK
    }
    runner_orders {
        int order_id PK
        int runner_id FK
        datetime2 pickup_time
        numeric distance
        int duration
        varchar cancellation
    }
    customer_orders {
        int order_id FK
        int customer_id
        int pizza_id FK
        int exclusions
        int extras
        datetime2 order_time
    }
```

---

## 🧪 Sample Data

- **4 runners**, registered between 2021-01-01 and 2021-01-15
- **2 pizzas:** Meat Lovers and Vegetarian
- **12 toppings:** Bacon, BBQ Sauce, Beef, Cheese, Chicken, Mushrooms, Onions, Pepperoni, Peppers, Salami, Tomatoes, Tomato Sauce
- **10 orders** containing **16 pizzas** from 5 customers (IDs 101–105)
- **2 cancelled orders:** one by the restaurant, one by the customer

### Data cleaning step

Some pickup times were entered with the year 2020. They are corrected with:

```sql
UPDATE runner_orders
SET pickup_time = DATEADD(YEAR, 1, pickup_time)
WHERE YEAR(pickup_time) = 2020;
```

---

## 📊 Analysis Sections & Questions

### 🍕 A. Pizza Metrics

1. How many pizzas were ordered?
2. How many unique customer orders were made?
3. How many successful orders were delivered by each runner?
4. How many of each type of pizza was delivered?
5. How many Vegetarian and Meat Lovers pizzas were ordered by each customer?
6. What was the maximum number of pizzas delivered in a single order?
7. For each customer, how many delivered pizzas had at least 1 change and how many had none?
8. How many delivered pizzas had both exclusions and extras?
9. What was the total volume of pizzas ordered for each hour of the day?
10. What was the volume of orders for each day of the week?

### 🏍 B. Runner & Customer Experience

1. How many runners signed up for each 1-week period?
2. What was the average time (minutes) for each runner to arrive at HQ to pick up the order?
3. Is there a relationship between the number of pizzas and how long the order takes to prepare?
4. What was the average distance travelled for each customer?
5. What was the difference between the longest and shortest delivery times?
6. What was the average speed for each runner for each delivery?
7. What is the successful delivery percentage for each runner?

### 🧀 C. Ingredient Optimisation

1. What are the standard ingredients for each pizza?
2. What was the most commonly added extra?
3. What was the most common exclusion?
4. Generate an order item description for each record in `customer_orders` (for example `Meat Lovers - Exclude Cheese - Extra Bacon`).
5. What is the total quantity of each ingredient used in all delivered pizzas, sorted by most frequent first?

### 💰 D. Pricing

1. If Meat Lovers costs **$12** and Vegetarian costs **$10** with no charge for changes, how much money has Pizza Runner made so far (no delivery fees)?
2. What if there was an additional **$1 charge** for any pizza extra?

---

## 💡 Key Insights

| Area | Finding |
|------|---------|
| **Orders** | 16 pizzas were ordered across 10 unique orders |
| **Best seller** | Meat Lovers is the most popular pizza |
| **Peak time** | Order volume rises around 6:00 PM |
| **Busiest day** | Friday has the highest order volume |
| **Most reliable runner** | Runner 1 has a 100% successful delivery rate |
| **Cancellations** | Runner 2 and 3 cancellations came from the customer and restaurant, not runner mistakes |
| **Fastest pickup** | Runner 3 arrives fastest, averaging about 10 minutes |
| **Fastest delivery** | Runner 2 has the highest average speed (about 1.05 km/min) |
| **Most added extra** | Bacon |
| **Most excluded topping** | Cheese |
| **Most used ingredient** | Mushrooms |
| **Customised pizzas** | Only 2 delivered pizzas had both exclusions and extras |
| **Revenue** | **$138** with no extra charges, **$142** with a $1 charge per extra |

---

## 🧠 SQL Concepts Used

- `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`
- `INSERT`, `UPDATE`
- `JOIN`, `LEFT JOIN`, `CROSS JOIN`
- `GROUP BY`, `ORDER BY`, `TOP`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MAX`, `MIN`
- `CASE WHEN` expressions
- Common Table Expressions (CTEs)
- Date functions: `DATEPART`, `DATENAME`, `DATEDIFF`, `DATEADD`
- `ISNULL`, `DISTINCT`
- String concatenation for building order descriptions

---



## 📁 Project Structure

```
Pizza-Runner/
├── PizzaRunner_Final.sql   # Schema, data, and all analysis queries
└── README.md               # Project documentation
```

---



⭐ If you found this project useful, consider giving it a star!
