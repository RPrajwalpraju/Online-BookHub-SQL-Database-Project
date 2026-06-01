# 📚 Online BookHub – SQL Database Project

## Project Overview

Online BookHub is a PostgreSQL-based database project that simulates an online bookstore management system. The project is designed using relational database concepts where customers can browse books and place orders.

The objective of this project is to practice SQL concepts through real-world business scenarios while performing data analysis and extracting meaningful insights from transactional data.

The project includes database creation, data loading, querying, and analytical operations using SQL.

---

## Project Objectives

* Design a relational database for an online bookstore system
* Import and manage data from multiple CSV files
* Perform data analysis using SQL queries
* Extract business insights from transactional data
* Practice SQL concepts from beginner to advanced level

---

## Dataset Information

**Data Source:** AI-generated dataset

Three CSV datasets were used:

### Books

Contains book-related information:

* Book_ID
* Title
* Author
* Genre
* Published_Year
* Price
* Stock

### Customers

Contains customer information:

* Customer_ID
* Name
* Email
* Phone
* City
* Country

### Orders

Contains transaction details:

* Order_ID
* Customer_ID
* Book_ID
* Order_Date
* Quantity
* Total_Amount

---

## Tools Used

* PostgreSQL
* SQL
* CSV files
* pgAdmin

---

## SQL Concepts Used

Functions Used

Aggregate Functions
- SUM()
- AVG()
- COUNT()

Conditional Functions
- CASE
- COALESCE()

Window Functions
- ROW_NUMBER()
- RANK()

Join Operations
- INNER JOIN
- LEFT JOIN
### SQL Command Types

**DDL (Data Definition Language)**

* CREATE TABLE
* DROP TABLE

**DML (Data Manipulation Language)**

* COPY
* SELECT

**DQL (Data Query Language)**

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING

---

## Data Types Used

* SERIAL
* VARCHAR
* INT
* NUMERIC
* DATE

---

## Operators Used

### Comparison Operators

* =
* >
* > =

### Logical Operators

* AND
* OR

### Other Operators

* BETWEEN
* IN
* DISTINCT

---

## Functions Used

### Aggregate Functions

* SUM()
* AVG()
* COUNT()

### Null Handling Function

* COALESCE()

### Sorting and Limiting

* ORDER BY
* LIMIT

### Join Operations

* INNER JOIN
* LEFT JOIN

---

## Data Preparation Steps

1. Created relational tables using primary and foreign keys
2. Imported data from CSV files
3. Verified data consistency
4. Checked relationships between tables
5. Structured datasets for analytical queries

---

## Tasks Performed

* Retrieved books by genre and publication year
* Analyzed customer order patterns
* Calculated total revenue
* Identified high-value customers
* Evaluated inventory status
* Generated sales insights by author and genre
* Measured customer purchasing behavior

---

## Key Business Insights / Data Exploration

### Total Revenue Generated

Calculated total revenue generated from all book orders.

### Most Frequently Ordered Book

Identified the book with the highest order frequency.

### Customer Spending Analysis

Determined customers with the highest spending behavior.

### Genre Performance Analysis

Measured total quantity sold across different genres.

### Inventory Analysis

Calculated remaining stock after order fulfillment.

## Advanced SQL Analysis

### Customer Segmentation using CASE

Customers were classified into Premium, Regular, and Occasional categories based on total purchase amount.

Business value:

* Helps identify high-value customers
* Supports marketing and customer retention strategies

### Sales Ranking using ROW_NUMBER()

Books were ranked according to quantity sold.

Business value:

* Helps identify best-selling products
* Useful for inventory planning and recommendation systems

Strong analytical query:

```sql
SELECT b.book_id,
       b.title,
       b.stock,
       COALESCE(SUM(o.quantity),0) AS ordered_quantity,
       b.stock - COALESCE(SUM(o.quantity),0) AS remaining_quantity
FROM Books b
LEFT JOIN Orders o
ON o.book_id=b.book_id
GROUP BY b.book_id
ORDER BY b.book_id;
```

This query combines:

* LEFT JOIN
* Aggregate functions
* COALESCE()
* Business logic calculations

and helps monitor inventory availability after sales.

---

## Challenges Faced

* Designing relationships between multiple tables
* Maintaining consistency between primary and foreign keys
* Handling NULL values during calculations
* Writing analytical queries using joins and aggregation
* Understanding how multiple tables interact in real-world scenarios

---

## Future Improvements

* Add Window Functions
* Add Stored Procedures
* Add Views
* Create Triggers
* Create indexes for optimization
* Build Power BI dashboard using this dataset
* Connect SQL database directly with visualization tools

---

## Project Outcome

This project improved my understanding of SQL database design, joins, aggregation, data analysis techniques, and solving business problems using structured datasets.
