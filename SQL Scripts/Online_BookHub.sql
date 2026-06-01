/*ONLINE_BOOKHUB – SQL Database Project
Project OverviewONLINE_BOOKHUB is a SQL-based database management project developed using PostgreSQL. 
The project simulates an online bookstore system where customers can browse books and 
place orders. The database is designed using relational database concepts and includes 
multiple SQL operations, functions, joins, operators, aggregate functions, conditional logic,
window functions, and advanced queries for data analysis.
This project demonstrates practical implementation of SQL concepts ranging from basic 
data retrieval to advanced analytical queries using real-world business scenarios*/


-- Creating Tables--
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);


DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);


DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


--Import Data into Customers Table
copy Orders(Order_ID, Customer_ID, Book_ID, Order_Date,Quantity,Total_Amount)
FROM 'C:/Users/Praju/Desktop/praj/Orders.csv' 
CSV HEADER;

---------------------- BASIC QUERIES---------------------

--1) Retrieve all books in the "Fiction" genre

SELECT *  FROM Books
WHERE Genre='Fiction';

--2) Find books published after the year 1950

SELECT * FROM Books
WHERE published_year >1950;

--3) List all customers from the Canada

SELECT * FROM Customers
WHERE country ='Canada';

--4) Show orders placed in November 2023

SELECT * FROM orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5) Retrieve the total stock of books available

SELECT SUM(stock) AS Total_stock
FROM Books;

--6) Find the details of the most expensive book

SELECT * FROM Books 
ORDER BY Price DESC 
LIMIT 1;

--7) Show all customers who ordered more than 1 quantity of a book

SELECT * FROM Orders
WHERE quantity >1;

--8) Retrieve all orders where the total amount exceeds $20

SELECT * FROM Orders
WHERE total_amount >20;


--9) List all genres available in the Books table

SELECT DISTINCT genre FROM Books;

--10) Find the book with the lowest stock

SELECT * FROM Books 
ORDER BY stock ASC;
--LIMIT 1;

--11) Calculate the total revenue generated from all orders

SELECT SUM (total_amount) AS Total_revenue 
FROM Orders;

---------------------- ADVANCE QUERIES---------------------

--1) Retrieve the total number of books sold for each genre
SELECT * FROM Orders;

SELECT b.genre, SUM (o.quantity) AS total_qunatity_sold
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.genre;

--2) Find the average price of books in the "Fantasy" genre

SELECT AVG(price) AS avg_price
FROM Books
WHERE genre='Fantasy';

--3) List customers who have placed at least 2 orders
SELECT o.customer_id, c.name, COUNT (o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT (order_id) >=2;

--4) Find the most frequently ordered book

SELECT book_id, COUNT(order_id) AS Order_count
FROM Orders
GROUP BY book_id
ORDER BY Order_count DESC LIMIT 1;
-- adding book title to it
SELECT b.title, o.book_id, COUNT(o.order_id) AS Order_count
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY Order_count DESC LIMIT 1;

--5) Show the top 3 most expensive books of 'Fantasy' Genre 

SELECT * FROM Books
WHERE genre='Fantasy'
ORDER BY Price DESC
LIMIT 3;

--6) Retrieve the total quantity of books sold by each author

SELECT b.author, SUM (o.quantity) AS Total_books_sold
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.author;

--7) List the cities where customers who spent over $30 are located

SELECT DISTINCT c.city , total_amount
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
WHERE o.total_amount > 30;

--8) Find the customer who spent the most on orders

SELECT  c.customer_id , c.name, SUM (o.total_amount) AS Total_spent
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders

SELECT b.book_id, b.title, b.stock, COALESCE (SUM(o.quantity), 0) AS ordered_quantity,
		b.stock - COALESCE (SUM(o.quantity), 0) AS remaining_quantity
FROM Books b
LEFT JOIN Orders o ON o.book_id= b.book_id
GROUP BY b.book_id 
ORDER BY b.book_id;

-- 10) Categorise customer segmentation based on spending using CASE function

SELECT c.customer_id, c.name,
    SUM(o.total_amount) AS total_spending,

    CASE
        WHEN SUM(o.total_amount) >= 1000 THEN 'Premium Customer'
        WHEN SUM(o.total_amount) >= 500 THEN 'Regular Customer'
        ELSE 'Occasional Customer'
    END AS customer_category

FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
ORDER BY total_spending DESC;

-- 11)  LIst the best selling books using ROW_NUMBER()

SELECT b.book_id, b.title,
    SUM(o.quantity) AS total_quantity_sold,

    ROW_NUMBER() OVER(
        ORDER BY SUM(o.quantity) DESC
    ) AS sales_rank

FROM books b
JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id,b.title;


















