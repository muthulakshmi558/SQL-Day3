CREATE DATABASE elearning_tracker;
USE elearning_tracker;

-- Users table
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100)
);

-- Instructors table
CREATE TABLE instructors (
  instructor_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  expertise VARCHAR(100)
);

-- Courses table
CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_title VARCHAR(100),
  category VARCHAR(100),
  instructor_id INT,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- Enrollments table
CREATE TABLE enrollments (
  enroll_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  course_id INT,
  progress DECIMAL(5,2), -- 100.00 means completed
  completed BOOLEAN,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Instructors
INSERT INTO instructors (name, expertise) VALUES
('Dr. Nair', 'Data Science'),
('Ms. Iyer', 'Web Development');

-- Users
INSERT INTO users (name, email) VALUES
('Ravi', 'ravi@mail.com'),
('Anita', 'anita@mail.com'),
('Kiran', 'kiran@mail.com'),
('Tina', 'tina@mail.com');

-- Courses
INSERT INTO courses (course_title, category, instructor_id) VALUES
('Python Basics', 'Programming', 1),
('React Mastery', 'Frontend', 2),
('Machine Learning', 'AI', 1),
('UI Design', 'Design', NULL); -- No instructor

-- Enrollments
INSERT INTO enrollments (user_id, course_id, progress, completed) VALUES
(1, 1, 100.00, TRUE),
(2, 1, 100.00, TRUE),
(3, 1, 75.00, FALSE),
(1, 2, 100.00, TRUE),
(2, 3, 100.00, TRUE),
(4, 2, 20.00, FALSE);

-- 1. Total enrollments per course
SELECT c.course_id, c.course_title, COUNT(e.enroll_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title;

-- 2. Average completion rate per instructor
SELECT i.instructor_id, i.name AS instructor_name,
       AVG(CASE WHEN e.completed = TRUE THEN 1 ELSE 0 END) * 100 AS avg_completion_percentage
FROM instructors i
JOIN courses c ON i.instructor_id = c.instructor_id
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY i.instructor_id, i.name;

-- 3. Courses with more than 20 completions
SELECT c.course_id, c.course_title, COUNT(e.enroll_id) AS total_completions
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.completed = TRUE
GROUP BY c.course_id, c.course_title
HAVING COUNT(e.enroll_id) > 20;

-- 4. INNER JOIN users and courses (with enrollment info)
SELECT u.name AS user_name, c.course_title, e.progress, e.completed
FROM users u
INNER JOIN enrollments e ON u.user_id = e.user_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- 5. LEFT JOIN to list courses without enrollments
SELECT c.course_id, c.course_title
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enroll_id IS NULL;

-- 6. SELF JOIN to compare users who completed the same course
SELECT u1.name AS user_1, u2.name AS user_2, c.course_title
FROM enrollments e1
JOIN enrollments e2 ON e1.course_id = e2.course_id
    AND e1.completed = TRUE AND e2.completed = TRUE
    AND e1.user_id < e2.user_id
JOIN users u1 ON e1.user_id = u1.user_id
JOIN users u2 ON e2.user_id = u2.user_id
JOIN courses c ON e1.course_id = c.course_id;
