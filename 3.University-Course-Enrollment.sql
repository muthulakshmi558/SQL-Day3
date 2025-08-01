CREATE DATABASE university_enrollment;
USE university_enrollment;

CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  major VARCHAR(100)
);

CREATE TABLE teachers (
  teacher_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  department VARCHAR(100)
);

CREATE TABLE courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_name VARCHAR(100),
  credits INT,
  teacher_id INT,
  FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE enrollments (
  enroll_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  course_id INT,
  grade DECIMAL(5,2),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Students
INSERT INTO students (name, email, major) VALUES
('Arjun', 'arjun@email.com', 'Computer Science'),
('Priya', 'priya@email.com', 'Physics'),
('Ravi', 'ravi@email.com', 'Mathematics');

-- Teachers
INSERT INTO teachers (name, department) VALUES
('Dr. Sharma', 'Computer Science'),
('Dr. Mehta', 'Physics');

-- Courses
INSERT INTO courses (course_name, credits, teacher_id) VALUES
('Data Structures', 4, 1),
('Quantum Mechanics', 3, 2),
('Linear Algebra', 3, NULL); -- Course without a teacher

-- Enrollments
INSERT INTO enrollments (student_id, course_id, grade) VALUES
(1, 1, 88.5),
(2, 2, 91.0),
(3, 1, 88.5),  -- Same grade and course as student 1 (for self join test)
(1, 2, 72.0);

-- 1. Count enrollments per course
SELECT c.course_id, c.course_name, COUNT(e.student_id) AS enrollment_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 2. Average grade per course and 3. HAVING avg grade > 75
SELECT c.course_id, c.course_name, AVG(e.grade) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.grade) > 75;

-- 4. INNER JOIN students and their course grades
SELECT s.student_id, s.name AS student_name, c.course_name, e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- 5. LEFT JOIN to list courses without enrollments
SELECT c.course_id, c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enroll_id IS NULL;

-- 6. SELF JOIN: students with same course and grade (peer pairing)
SELECT s1.name AS student_1, s2.name AS student_2, c.course_name, e1.grade
FROM enrollments e1
JOIN enrollments e2 ON e1.course_id = e2.course_id AND e1.grade = e2.grade AND e1.student_id < e2.student_id
JOIN students s1 ON e1.student_id = s1.student_id
JOIN students s2 ON e2.student_id = s2.student_id
JOIN courses c ON e1.course_id = c.course_id;
