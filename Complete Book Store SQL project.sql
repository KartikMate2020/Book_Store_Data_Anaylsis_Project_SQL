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

-- 1) Retrive all books in the "Fiction genere:

     SELECT * FROM Books
	 WHERE genre='Fiction';
 
-- 2) Find books published after the year 1950:

     SELECT * FROM Books
	 WHERE published_year>1950;

-- 3) List all coustmers from the Canada:

	 SELECT * FROM Customers
	 WHERE country='Canada';

-- 4) Show orderd place in November 2023;

     SELECT * FROM Orders
	 WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the Total Stock of Book Available:

     SELECT SUM(stock)AS Total_stock_books FROM Books;

-- 6) Find the details of the most expensive book:

	 SELECT * FROM Books
	 ORDER BY price DESC LIMIT 5;
     
-- 7) Show All Costomers who order more than 1 quantity Of Book;

      SELECT c.name,a.quantity
	  FROM Customers AS c
	  INNER JOIN Orders AS a
	  ON c.customer_id=a.customer_id
	  WHERE a.quantity>1;

	  SELECT * FROM Orders
	  WHERE quantity>1;

--8)  Retrieve all oredrs where the total amount exceeds $20

      SELECT * FROM Orders
	  WHERE total_amount>20;

-- 9) List all generes availabe in books table:

      SELECT DISTINCT genre FROM Books;1

-- 10) Find the book with the lowest stock:

      SELECT * FROM Books ORDER BY stock ASC;

-- 11) Calculate the total revenue Generated From all Orders:

      SELECT * ,(quantity*total_amount) AS total_rev FROM Orders;

      SELECT SUM(total_amount) AS Total_revnue FROM Orders;

-- ADVANCE QUESTION:

-- 1) Retrieve the total number of books sold for each genere:

	 SELECT b.genre,SUM(o.quantity) AS total_book
	 FROM Books AS b
	 INNER JOIN Orders AS o
	 ON b.book_id=o.book_id
	 GROUP BY b.genre
	 ORDER BY b.genre ASC;
	 
-- 2) Find the average price of books in the fantacy genre:    

	 SELECT AVG(price) AS Avg_price 
	 FROM Books
	 WHERE genre='Fantasy';
	 
-- 3) List Coustmers who have placed atleast two orders:

       SELECT c.name,COUNT(o.order_id) AS total_order
       FROM Customers AS c
	   INNER JOIN Orders AS o
	   ON c.customer_id=o.customer_id
	   GROUP BY c.name
	   HAVING COUNT(o.order_id)>=2;

-- 4) Find The Most Frequently Order Book:

      SELECT b.title ,o.book_id,COUNT(o.quantity) AS books_order  
	  FROM Orders AS o
	  INNER JOIN Books AS b
	  ON o.book_id=b.book_id
	  GROUP BY o.book_id,b.title
	  ORDER BY books_order DESC
	  LIMIT 2;

-- 5) Show the top 3 expensive books of the fantacy genre:

       SELECT b.title,b.genre,b.price
	   FROM Books AS b
	   INNER JOIN Orders AS o
	   ON b.book_id=o.book_id
	   WHERE b.genre='Fantasy'
	   ORDER BY b.price DESC
	   LIMIT 3;


	   SELECT * FROM Books
	   WHERE genre='Fantasy'
	   ORDER BY price DESC
	   LIMIT 3;
	   
-- 6) Retrive the Total Quantity of books sold by each author:
	   
       SELECT b.author,SUM(o.quantity)
	   FROM Books AS b
	   INNER JOIN Orders AS o
	   ON b.book_id=o.book_id
	   GROUP BY b.author;

-- 7) List The cities where coustmer who spent over $30 are located:

       SELECT DISTINCT c.city,o.total_amount
	   FROM Customers AS c
	   INNER JOIN Orders AS o
	   ON c.customer_id=o.customer_id
	   WHERE o.total_amount>30;
	    
-- 8) Find the customer who spent the most on orders:


      SELECT c.customer_id,c.name,SUM(o.total_amount) AS total_amt
	  FROM Customers AS c
	  INNER JOIN Orders AS o
	  ON c.customer_id=o.customer_id
	  GROUP BY 1,2
	  ORDER BY total_amt DESC
	  
	 




		  


	  