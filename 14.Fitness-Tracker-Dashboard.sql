-- 1️⃣ Create Database
CREATE DATABASE fitness_tracker;
USE fitness_tracker;

-- 2️⃣ Create Tables

-- Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    age INT,
    city VARCHAR(100),
    goal VARCHAR(100)
);

-- Trainers Table
CREATE TABLE trainers (
    trainer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    specialty VARCHAR(100)
);

-- Workouts Table
CREATE TABLE workouts (
    workout_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    trainer_id INT,
    calories_burned INT,
    session_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

-- Goals Table
CREATE TABLE goals (
    goal_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    goal_description VARCHAR(255),
    target_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3️⃣ Insert Sample Data

-- Users
INSERT INTO users (name, email, age, city, goal) VALUES
('Ravi', 'ravi@mail.com', 25, 'Chennai', 'Weight Loss'),
('Sneha', 'sneha@mail.com', 30, 'Delhi', 'Muscle Gain'),
('Amit', 'amit@mail.com', 28, 'Chennai', 'Weight Loss'),
('Neha', 'neha@mail.com', 24, 'Mumbai', 'Stamina'),
('Karan', 'karan@mail.com', 32, 'Delhi', 'Muscle Gain');

-- Trainers
INSERT INTO trainers (name, specialty) VALUES
('Ajay', 'Cardio'),
('Priya', 'Strength'),
('Vikram', 'Yoga');

-- Workouts
INSERT INTO workouts (user_id, trainer_id, calories_burned, session_date) VALUES
(1, 1, 300, '2025-07-01'),
(1, 1, 280, '2025-07-03'),
(1, 2, 350, '2025-07-05'),
(2, 2, 400, '2025-07-02'),
(2, 2, 420, '2025-07-04'),
(2, 3, 390, '2025-07-06'),
(2, 2, 380, '2025-07-08'),
(3, 1, 300, '2025-07-01'),
(3, 1, 320, '2025-07-03'),
(3, 2, 310, '2025-07-05'),
(3, 2, 290, '2025-07-07'),
(3, 3, 330, '2025-07-09');

-- Goals
INSERT INTO goals (user_id, goal_description, target_date) VALUES
(1, 'Lose 5kg in 2 months', '2025-09-01'),
(2, 'Gain 3kg muscle mass', '2025-09-15'),
(3, 'Lose 5kg in 2 months', '2025-09-01'),
(4, 'Improve stamina for marathon', '2025-10-01'),
(5, 'Gain 3kg muscle mass', '2025-09-15');

-- 4️⃣ Queries

-- 🔥 Average calories burned per workout
SELECT 
  AVG(calories_burned) AS avg_calories_burned
FROM workouts;

-- 📊 Users with more than 10 workout sessions
SELECT 
  u.user_id, 
  u.name, 
  COUNT(w.workout_id) AS session_count
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id
HAVING COUNT(w.workout_id) > 10;

-- 🔗 INNER JOIN users and workouts
SELECT 
  u.user_id,
  u.name,
  w.workout_id,
  w.calories_burned
FROM users u
INNER JOIN workouts w ON u.user_id = w.user_id;

-- 👥 LEFT JOIN trainers and users
SELECT 
  t.trainer_id,
  t.name AS trainer_name,
  u.user_id,
  u.name AS user_name
FROM trainers t
LEFT JOIN workouts w ON t.trainer_id = w.trainer_id
LEFT JOIN users u ON w.user_id = u.user_id;

-- 🤝 SELF JOIN to group users with similar goals
SELECT 
  u1.user_id AS user1_id,
  u1.name AS user1_name,
  u2.user_id AS user2_id,
  u2.name AS user2_name,
  u1.goal
FROM users u1
JOIN users u2 
  ON u1.goal = u2.goal 
  AND u1.user_id < u2.user_id;
