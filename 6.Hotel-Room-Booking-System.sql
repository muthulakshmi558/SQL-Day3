-- Create database
CREATE DATABASE hotel_booking;
USE hotel_booking;

-- Rooms Table
CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(10),
    room_type VARCHAR(50),
    price_per_night DECIMAL(10, 2)
);

-- Guests Table
CREATE TABLE guests (
    guest_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_name VARCHAR(100),
    email VARCHAR(100)
);

-- Bookings Table
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

-- Payments Table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    amount_paid DECIMAL(10, 2),
    payment_date DATE,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- Rooms
INSERT INTO rooms (room_number, room_type, price_per_night) VALUES
('101', 'Deluxe', 3000.00),
('102', 'Standard', 2000.00),
('103', 'Suite', 5000.00);

-- Guests
INSERT INTO guests (guest_name, email) VALUES
('Arun Kumar', 'arun@example.com'),
('Sneha Rao', 'sneha@example.com'),
('Vijay Dev', 'vijay@example.com');

-- Bookings
INSERT INTO bookings (guest_id, room_id, check_in, check_out) VALUES
(1, 1, '2025-07-20', '2025-07-23'),
(1, 1, '2025-07-25', '2025-07-28'),
(2, 2, '2025-07-22', '2025-07-23'),
(3, 1, '2025-07-27', '2025-07-29'),
(1, 2, '2025-07-29', '2025-07-30'),
(2, 1, '2025-07-31', '2025-08-02');

-- Payments
INSERT INTO payments (booking_id, amount_paid, payment_date) VALUES
(1, 9000.00, '2025-07-20'),
(2, 9000.00, '2025-07-25'),
(3, 2000.00, '2025-07-22'),
(4, 6000.00, '2025-07-27'),
(5, 2000.00, '2025-07-29'),
(6, 6000.00, '2025-07-31');

-- 1. Total amount paid per guest
SELECT 
    g.guest_id,
    g.guest_name,
    SUM(p.amount_paid) AS total_paid
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY g.guest_id, g.guest_name;

-- 2. Rooms booked more than 5 times
SELECT 
    r.room_id,
    r.room_number,
    COUNT(b.booking_id) AS booking_count
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_number
HAVING COUNT(b.booking_id) > 5;

-- 3. Group bookings by room type and calculate avg stay duration
SELECT 
    r.room_type,
    AVG(DATEDIFF(b.check_out, b.check_in)) AS avg_stay_days
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
GROUP BY r.room_type;

-- 4. INNER JOIN: guests ↔ bookings ↔ rooms
SELECT 
    g.guest_name,
    r.room_number,
    b.check_in,
    b.check_out
FROM guests g
INNER JOIN bookings b ON g.guest_id = b.guest_id
INNER JOIN rooms r ON b.room_id = r.room_id;

-- 5. FULL OUTER JOIN rooms and bookings (simulated using UNION)
SELECT 
    r.room_id,
    r.room_number,
    b.booking_id,
    b.check_in
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
UNION
SELECT 
    r.room_id,
    r.room_number,
    b.booking_id,
    b.check_in
FROM rooms r
RIGHT JOIN bookings b ON r.room_id = b.room_id;

-- 6. SELF JOIN to find guests who booked same room multiple times
SELECT 
    g1.guest_name,
    r.room_number,
    b1.booking_id AS booking_1,
    b2.booking_id AS booking_2
FROM bookings b1
JOIN bookings b2 
    ON b1.guest_id = b2.guest_id 
    AND b1.room_id = b2.room_id 
    AND b1.booking_id < b2.booking_id
JOIN guests g1 ON b1.guest_id = g1.guest_id
JOIN rooms r ON b1.room_id = r.room_id;
