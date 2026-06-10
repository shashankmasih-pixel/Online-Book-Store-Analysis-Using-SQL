-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the Database
\c OnlinBookstore;

-- Create Tables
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

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Book_ID INT REFERENCES Books(Book_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- Import Data into Books Table
COPY Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
FROM "C:\Users\Asus\OneDrive\Desktop\SQL\SQL Project Online Bookstore\CSV\Books.csv"
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM "C:\Users\Asus\OneDrive\Desktop\SQL\SQL Project Online Bookstore\CSV\Customers.csv"
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
FROM "C:\Users\Asus\OneDrive\Desktop\SQL\SQL Project Online Bookstore\CSV\Customers.csv"
CSV HEADER;



-- SQL Project Basic Questions with Solutions:-


-- 1) Retrieve all books in the "Fiction" genre:

SELECT * FROM Books
WHERE Genre = 'Fiction';

-- 2) Find books published after the year 1950:

SELECT * FROM Books
WHERE published_year > 1950;

-- 3) List all customers from the Canada:

SELECT * FROM Customers
WHERE country = 'Canada';

-- 4) Show orders placed in November 2023:

SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrive the total stock of books available:

SELECT SUM(stock) AS Total_Stock
FROM Books;

-- 6) Find the details of the most expensive books:

SELECT * FROM Books 
ORDER BY price DESC
LIMIT 1;

-- 7) Show all the customers who ordered more than 1 quantity of a book:

SELECT * FROM Orders
WHERE quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT * FROM Orders
WHERE total_amount > 20;

-- 9) List all the genres available in the books tables:

SELECT DISTINCT genre
FROM Books;

-- 10) Find the book with the lowest stock:

SELECT * FROM Books 
ORDER BY stock ASC
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:

SELECT SUM (total_amount) AS Revenue
FROM Orders;





-- SQL Project Advance Questions with Solutions:-


-- 1)  Retrive the total numder of books sold for each genre:

SELECT * FROM Books;
SELECT * FROM Orders;

SELECT Books.genre, SUM(Orders.quantity) AS Total_Books_Sold
FROM Orders
JOIN Books ON Orders.book_id = Books.book_id
GROUP BY Books.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:

SELECT * FROM Books;

SELECT AVG(price) AS Average_Price
FROM Books
WHERE Genre = 'Fantasy';


-- 3) List customer who aleast placed 2 orders:

SELECT * FROM Customers;
SELECT * FROM Orders;

SELECT Orders.customer_id, Customers.name, COUNT(Orders.order_id) AS ORDER_COUNT
FROM Orders
JOIN Customers ON Orders.customer_id = Customers.customer_Id
GROUP BY Orders.customer_id, Customers.name
HAVING COUNT(order_id) >= 2;


-- 4) Find the most frequently ordered book:

SELECT * FROM Books;
SELECT * FROM Orders;

SELECT Orders.book_id, Books.title, COUNT(Orders.order_id) AS ORDER_COUNT
FROM Orders
JOIN Books ON Orders.book_id = Books.book_id
GROUP BY Orders.book_id, Books.title
ORDER BY ORDER_COUNT DESC LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' genre:

SELECT * FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:

SELECT * FROM Books;
SELECT * FROM Orders;

SELECT Books.author, SUM(Orders.quantity) AS Total_Books_Sold
FROM Orders
JOIN Books ON Orders.book_id = Books.book_id
GROUP BY Books.author;


-- 7) List the cities where customer who spent over $30 are located:

SELECT * FROM Customers;
SELECT * FROM Orders;

SELECT DISTINCT Customers.city, total_amount
FROM Orders
JOIN customers ON Orders.customer_id = Customers.customer_id
WHERE Orders.total_amount > 30;


-- 8) Find the customer who spent the most on orders:

SELECT * FROM Customers;
SELECT * FROM Orders;

SELECT Customers.customer_id, Customers.name, SUM(Orders.total_amount) AS Total_Spent
FROM Orders
JOIN customers ON Orders.customer_id = Customers.customer_id
GROUP BY Customers.customer_id, CustomerS.name
ORDER BY Total_Spent DESC LIMIT 1;


-- 9) Calculate the stock remaining after fullfilling all orders:

SELECT * FROM Books;

SELECT Books.book_id, Books.title, Books.stock, COALESCE(SUM(Orders.quantity), 0) AS Order_quantity,
	Books.stock - COALESCE(SUM(Orders.quantity), 0) AS Remaining_Quantity
FROM Books
LEFT JOIN Orders ON Books.book_id = Orders.book_id
GROUP BY Books.book_id
ORDER BY Books.book_id;


