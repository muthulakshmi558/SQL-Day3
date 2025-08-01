CREATE DATABASE movie_streaming;
USE movie_streaming;

-- Users Table
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  subscription_id INT
);

-- Subscriptions Table
CREATE TABLE subscriptions (
  subscription_id INT AUTO_INCREMENT PRIMARY KEY,
  plan_name VARCHAR(50),
  price DECIMAL(6,2)
);

-- Movies Table
CREATE TABLE movies (
  movie_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100),
  genre VARCHAR(50),
  duration INT -- in minutes
);

-- Views Table
CREATE TABLE views (
  view_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  movie_id INT,
  watch_time INT, -- in minutes
  view_date DATE,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- Subscriptions
INSERT INTO subscriptions (plan_name, price) VALUES
('Basic', 199.00),
('Premium', 499.00);

-- Users
INSERT INTO users (name, email, subscription_id) VALUES
('Amit', 'amit@mail.com', 1),
('Neha', 'neha@mail.com', 2),
('Rahul', 'rahul@mail.com', 1),
('Sara', 'sara@mail.com', NULL); -- No subscription

-- Movies
INSERT INTO movies (title, genre, duration) VALUES
('Matrix Reloaded', 'Sci-Fi', 136),
('The Notebook', 'Romance', 123),
('Avengers', 'Action', 143),
('Inception', 'Sci-Fi', 148);

-- Views
INSERT INTO views (user_id, movie_id, watch_time, view_date) VALUES
(1, 1, 130, '2025-07-25'),
(2, 1, 136, '2025-07-26'),
(3, 1, 90, '2025-07-26'),
(2, 3, 143, '2025-07-27'),
(1, 2, 100, '2025-07-28'),
(3, 4, 120, '2025-07-29');

-- 1. Total views per movie
SELECT m.movie_id, m.title, COUNT(v.view_id) AS total_views
FROM movies m
LEFT JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.movie_id, m.title;

-- 2. Average watch time per genre
SELECT m.genre, AVG(v.watch_time) AS avg_watch_time
FROM movies m
JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.genre;

-- 3. Movies with more than 500 views
SELECT m.movie_id, m.title, COUNT(v.view_id) AS total_views
FROM movies m
JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(v.view_id) > 500;

-- 4. INNER JOIN views and movies
SELECT v.view_id, u.name AS user_name, m.title AS movie_title, v.watch_time
FROM views v
INNER JOIN users u ON v.user_id = u.user_id
INNER JOIN movies m ON v.movie_id = m.movie_id;

-- 5. LEFT JOIN users and subscriptions
SELECT u.user_id, u.name, s.plan_name, s.price
FROM users u
LEFT JOIN subscriptions s ON u.subscription_id = s.subscription_id;

-- 6. SELF JOIN: users with same subscription plan (friends)
SELECT u1.name AS user_1, u2.name AS user_2, s.plan_name
FROM users u1
JOIN users u2 ON u1.subscription_id = u2.subscription_id AND u1.user_id < u2.user_id
JOIN subscriptions s ON u1.subscription_id = s.subscription_id;
