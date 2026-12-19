# Bookstore Sales Analysis Using SQL

## Project Overview
This project focuses on analysing bookstore sales data using SQL and PostgreSQL. The goal is to explore book sales, customer purchasing behaviour, revenue patterns and inventory information through SQL queries.

## Database Structure

The project contains three main tables:

- **Books:** Book ID, title, author, genre, publication year, price and stock.
- **Customers:** Customer ID, name, city and email.
- **Orders:** Order ID, customer ID, book ID, order date, quantity and total amount.

## SQL Concepts Used

- Database and table creation
- Primary Keys and Foreign Keys
- SELECT, WHERE and DISTINCT
- ORDER BY and LIMIT
- Aggregate Functions (SUM, AVG, COUNT)
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- COALESCE

## Business Questions Answered

1. What are the available books in the bookstore?
2. Which books belong to a particular genre?
3. What are the most expensive books?
4. Which books are ordered most frequently?
5. How many customers are from each city?
6. Which customers have placed multiple orders?
7. What is the total revenue generated?
8. Who is the highest-spending customer?
9. What is the remaining inventory of books?
10. Which cities generate the highest sales?

## Tools Used

- PostgreSQL
- SQL
- Git
- GitHub

## Project Files

- `Books.csv` – Book dataset
- `Customers.csv` – Customer dataset
- `Orders.csv` – Orders dataset
- `bookstore_analysis.sql` – SQL queries for analysis

## How to Run

1. Install PostgreSQL.
2. Create a database for the bookstore project.
3. Import the three CSV datasets into their respective tables.
4. Open `bookstore_analysis.sql` in pgAdmin or your preferred SQL editor.
5. Execute the queries to explore the data.

## Author

**Shubhojeet Roy**

GitHub: [Shubhojeet28](https://github.com/Shubhojeet28)
