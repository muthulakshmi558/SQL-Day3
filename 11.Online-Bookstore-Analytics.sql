-- Create and use the database
CREATE DATABASE online_bookstore;
USE online_bookstore;

-- Authors Table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100),
    country VARCHAR(100)
);

-- Books Table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150),
    genre VARCHAR(50),
    author_id INT,
    price DECIMAL(10,2),
    rating DECIMAL(2,1),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100)
);

-- Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    customer_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Authors
INSERT INTO authors (author_name, country) VALUES
('Chetan Bhagat', 'India'),
('J.K. Rowling', 'UK'),
('George R.R. Martin', 'USA'),
('Preeti Shenoy', 'India');

-- Books
INSERT INTO books (title, genre, author_id, price, rating) VALUES
('Half Girlfriend', 'Romance', 1, 250.00, 4.2),
('Harry Potter', 'Fantasy', 2, 550.00, 4.8),
('Game of Thrones', 'Fantasy', 3, 600.00, 4.7),
('Life is What You Make It', 'Motivational', 4, 300.00, 4.6),
('One Indian Girl', 'Drama', 1, 200.00, 4.1),
('A Song of Ice and Fire', 'Fantasy', 3, 700.00, 4.9);

-- Customers
INSERT INTO customers (customer_name, email) VALUES
('Ravi Patel', 'ravi@example.com'),
('Anjali Rao', 'anjali@example.com'),
('Karan Mehra', 'karan@example.com'),
('Sana Khan', 'sana@example.com');

-- Sales
INSERT INTO sales (book_id, customer_id, quantity, sale_date) VALUES
(1, 1, 3, '2025-07-01'),
(2, 1, 5, '2025-07-02'),
(3, 2, 2, '2025-07-03'),
(4, 2, 1, '2025-07-04'),
(5, 3, 6, '2025-07-05'),
(2, 3, 4, '2025-07-06'),
(3, 1, 1, '2025-07-07'),
(6, 4, 10, '2025-07-08'),
(6, 2, 95, '2025-07-09');

-- 1. Top-selling authors (GROUP BY, SUM of quantity)
SELECT 
    a.author_name,
    SUM(s.quantity) AS total_books_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN sales s ON b.book_id = s.book_id
GROUP BY a.author_id, a.author_name
ORDER BY total_books_sold DESC;

-- 2. Books with rating > 4.5 and sold > 100 times
SELECT 
    b.title,
    b.rating,
    SUM(s.quantity) AS total_sold
FROM books b
JOIN sales s ON b.book_id = s.book_id
GROUP BY b.book_id, b.title, b.rating
HAVING b.rating > 4.5 AND SUM(s.quantity) > 100;

-- 3. Customers with more than 5 purchases (HAVING)
SELECT 
    c.customer_name,
    COUNT(s.sale_id) AS total_purchases
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(s.sale_id) > 5;

-- 4. INNER JOIN: books ↔ sales ↔ customers
SELECT 
    b.title,
    s.sale_date,
    s.quantity,
    c.customer_name
FROM books b
INNER JOIN sales s ON b.book_id = s.book_id
INNER JOIN customers c ON s.customer_id = c.customer_id;

-- 5. FULL OUTER JOIN authors ↔ books (simulate with UNION)
SELECT 
    a.author_name,
    b.title
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
UNION
SELECT 
    a.author_name,
    b.title
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id;

-- 6. SELF JOIN: books with same genre
SELECT 
    b1.title AS book_1,
    b2.title AS book_2,
    b1.genre
FROM books b1
JOIN books b2 ON b1.genre = b2.genre AND b1.book_id < b2.book_id;
