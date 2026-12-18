CREATE TABLE books(
Book_ID INT PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);

CREATE TABLE customers(
Customer_ID INT PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(100)
);

CREATE TABLE orders(
Order_ID INT PRIMARY KEY,
Customer_ID INT REFERENCES customers(Customer_ID),
Book_ID INT REFERENCES books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

COPY customers(Customer_ID,Name,Email,Phone,City,Country
)
FROM 'C:\SQL RESUME PROJECT\Customers.csv'
CSV HEADER;

COPY books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock
)
FROM 'C:\SQL RESUME PROJECT\Books.csv'
CSV HEADER;

COPY orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount
)
FROM 'C:\SQL RESUME PROJECT\Orders.csv'
CSV HEADER;

SELECT * FROM customers;
SELECT * FROM books;
SELECT * FROM orders;

-- 1.Retrive Fiction genre book
SELECT * FROM books
WHERE genre='Fiction';

--2.book published after 1950
SELECT * FROM books
WHERE published_year > 1950;

--3.list customer from canada
SELECT * FROM customers
WHERE country='Canada' ;

--4.order placed in november 2023
SELECT * FROM orders
WHERE order_date between '2023-11-01' and '2023-11-30' ;

--5.total stocks of books available
SELECT sum(stock) FROM books as total_stock;

--6.find detail most expensive book
SELECT * from books order by price desc limit 1;

--7.Show all customers who order more that one book
select c.name,o.quantity from 
customers c 
inner join 
orders o
on c. customer_id = o.customer_id
where o.quantity > 1; 

--8.Retrive all order where the total amount exceeds than 20
SELECT * FROM orders
WHERE total_amount > 20;

--9.List all the genre available in the book table

SELECT DISTINCT genre FROM books;

--10. Find the book with the lowest stock
SELECT * FROM books order by stock limit 5;

--11.Calculate the total revenuegenerated from all order
SELECT sum(total_amount)as total_revenue FROM orders ;
-------------------------------------
SELECT * FROM customers;
SELECT * FROM books;
SELECT * FROM orders;
-------------------------------------
--ADVANCED QUERY

--1.Retrieve the total number of books sold for each genre;
select b.genre, sum(o.quantity)
from books b inner join orders o
on b.book_id= o.book_id
group by b.genre;

--2. Find average price of books in the "fantasy" genre;
select avg(price) as average_price
from books where genre='Fantasy';

--3.List Customers who have placed order at least 2 orders;
select o.customer_id,c.name,count(o.order_id) as order_count
from orders o
inner join customers c on c.customer_id = o.customer_id
group by o.customer_id , c.name 
having count(order_id) >=2;

--4.Find the most frequently ordered book;

select o.book_id,b.title,count(o.book_id) as book_count
from books b inner join orders o on b.book_id = o.book_id
group by o.book_id, b.title
order by count(o.book_id) desc;

--5.Show the top 3 most expensive book of 'Fantasy' Genre;
Select * from books
where genre='Fantasy'
order by price desc
limit 3;

--6.Retrieve the total quantity of book sold by each author;
select b.author,sum(o.quantity) 
from books b
join orders o 
on b.book_id=o.book_id
group by b.author
order by sum(o.quantity) desc;

--7.List the cities where customers who spent over $30 are located;
select  distinct c.city,o.total_amount
from customers c
join orders o on c.customer_id = o.customer_id
where o.total_amount >30;

--8.Find the customer who spent the most on order;
select c.name,sum(o.total_amount)
from customers c inner join orders o 
on c.customer_id=o.customer_id
group by c.name
order by sum(o.total_amount) desc limit 1;

--9. Calculate the stock remaing after fulfilling orders;
select b.book_id,b.title,b.stock-  Coalesce(sum(o.quantity),0) as remaining_quantity
from 
books b left join orders o on b.book_id=o.book_id
group by b.book_id order by b.book_id;

