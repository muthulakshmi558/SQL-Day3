-- Step 1: Create Database
CREATE DATABASE music_streaming_db;
USE music_streaming_db;

-- Step 2: Create Tables

-- Artists table
CREATE TABLE artists (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

-- Songs table
CREATE TABLE songs (
    song_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    genre VARCHAR(50),
    artist_id INT,
    duration INT, -- in seconds
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

-- Listeners table
CREATE TABLE listeners (
    listener_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    favorite_genre VARCHAR(50)
);

-- Plays table
CREATE TABLE plays (
    play_id INT PRIMARY KEY AUTO_INCREMENT,
    song_id INT,
    listener_id INT,
    play_duration INT, -- in seconds
    play_date DATE,
    FOREIGN KEY (song_id) REFERENCES songs(song_id),
    FOREIGN KEY (listener_id) REFERENCES listeners(listener_id)
);

-- Step 3: Insert Sample Data

-- Artists
INSERT INTO artists (name) VALUES
('A.R. Rahman'), ('Shreya Ghoshal'), ('Arijit Singh'), ('Badshah');

-- Songs
INSERT INTO songs (title, genre, artist_id, duration) VALUES
('Tum Tak', 'Romantic', 1, 240),
('Channa Mereya', 'Romantic', 3, 300),
('Kar Gayi Chull', 'Party', 4, 220),
('Sun Raha Hai', 'Sad', 3, 250),
('Manwa Laage', 'Romantic', 2, 260);

-- Listeners
INSERT INTO listeners (name, favorite_genre) VALUES
('Ravi', 'Romantic'),
('Sneha', 'Party'),
('Amit', 'Sad'),
('Kavya', 'Romantic'),
('Rahul', 'Party');

-- Plays
INSERT INTO plays (song_id, listener_id, play_duration, play_date) VALUES
(1, 1, 240, '2025-07-20'),
(2, 1, 290, '2025-07-21'),
(3, 2, 200, '2025-07-22'),
(4, 3, 240, '2025-07-22'),
(5, 4, 260, '2025-07-23'),
(1, 4, 240, '2025-07-24'),
(2, 4, 300, '2025-07-25'),
(3, 5, 210, '2025-07-26'),
(1, 1, 240, '2025-07-26'),
(1, 1, 240, '2025-07-27'),
(1, 1, 240, '2025-07-28');

-- Step 4: Required Queries

-- 1. Total plays per song
SELECT 
    s.song_id,
    s.title,
    COUNT(p.play_id) AS total_plays
FROM songs s
LEFT JOIN plays p ON s.song_id = p.song_id
GROUP BY s.song_id, s.title;

-- 2. Average play duration per genre
SELECT 
    s.genre,
    AVG(p.play_duration) AS avg_play_duration
FROM songs s
JOIN plays p ON s.song_id = p.song_id
GROUP BY s.genre;

-- 3. Artists with songs played > 1000 times
SELECT 
    a.artist_id,
    a.name AS artist_name,
    COUNT(p.play_id) AS total_plays
FROM artists a
JOIN songs s ON a.artist_id = s.artist_id
JOIN plays p ON s.song_id = p.song_id
GROUP BY a.artist_id, a.name
HAVING COUNT(p.play_id) > 1000;

-- 4. INNER JOIN: songs ↔ plays
SELECT 
    p.play_id,
    s.title AS song_title,
    p.play_duration,
    p.play_date
FROM plays p
INNER JOIN songs s ON p.song_id = s.song_id;

-- 5. RIGHT JOIN: listeners ↔ plays
SELECT 
    l.listener_id,
    l.name AS listener_name,
    p.play_id,
    p.play_date
FROM plays p
RIGHT JOIN listeners l ON p.listener_id = l.listener_id;

-- 6. SELF JOIN: listeners who play similar genres
SELECT 
    l1.name AS listener1,
    l2.name AS listener2,
    l1.favorite_genre
FROM listeners l1
JOIN listeners l2 
    ON l1.favorite_genre = l2.favorite_genre
    AND l1.listener_id < l2.listener_id;
