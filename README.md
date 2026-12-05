# SQL Learner Purchase & Course Performance Analysis

## Project Overview

This project focuses on analysing learner purchasing behaviour and course performance using MySQL. The main objective is to understand how learners purchase courses, identify popular courses, calculate revenue, and analyse spending patterns.

Through this project, I practised different SQL concepts and used them to solve real-world analytical questions.

## Objectives

- Calculate the total spending of each learner.
- Identify the top 3 most-purchased courses.
- Analyse category-wise revenue and unique learners.
- Find learners purchasing courses from multiple categories.
- Identify courses that have never been purchased.
- Compare learner spending with average spending.
- Classify learners based on their spending.
- Handle NULL values in purchase records.
- Create a view to analyse category performance.

## Database Tables

The project uses the following three tables:

### 1. Learners
Stores learner information such as:
- Learner ID
- Full Name
- Country

### 2. Courses
Stores course information such as:
- Course ID
- Course Name
- Category
- Unit Price

### 3. Purchases
Stores purchase information such as:
- Purchase ID
- Learner ID
- Course ID
- Quantity
- Purchase Date

## SQL Concepts Covered

| SQL Concept | Description |
|---|---|
| SELECT | Retrieve data from tables |
| WHERE | Filter records |
| ORDER BY | Sort the results |
| GROUP BY | Group similar records |
| HAVING | Filter grouped results |
| INNER JOIN | Retrieve matching records |
| LEFT JOIN | Retrieve all records from the left table |
| Aggregate Functions | SUM(), COUNT(), AVG() |
| Subqueries | Write queries inside another query |
| Correlated Subqueries | Use outer query values in inner queries |
| CTE | Use Common Table Expressions |
| CASE | Categorise learners based on spending |
| NULL Handling | Use IFNULL() and COALESCE() |
| VIEW | Create a virtual table for analysis |

## Analysis Questions

The project covers the following analytical tasks:

### Core Analytical Queries
- Learner-wise total spending.
- Top 3 most-purchased courses.
- Category-wise revenue and unique learners.
- Learners purchasing from multiple categories.
- Courses without any purchases.

### Subqueries & Correlated Subqueries
- Learners spending above the average.
- Courses priced higher than any Beginner category course.
- Learners spending above their country's average.

### CTE, CASE, NULL Handling & Views
- Calculate learner-wise spending using CTE.
- Classify learners into High Value, Medium Value, and Low Value.
- Display all courses with purchase counts.
- Create a category performance view.

## Tools Used

- MySQL
- MySQL Workbench
- SQL

## Key Learnings

Through this assignment, I improved my understanding of SQL queries and learned how to analyse data using joins, aggregate functions, subqueries, CTEs, and views.

I also gained practical experience in identifying customer spending patterns, analysing course performance, and generating useful insights from database records.

## Conclusion

This project helped me gain practical knowledge of MySQL and understand how SQL can be used to solve real-world data analysis problems. It also improved my confidence in writing analytical queries and working with relational databases.

**Project Type:** SQL Data Analysis Assignment

**Database:** MySQL
