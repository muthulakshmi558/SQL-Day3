-- Create and use database
CREATE DATABASE flight_booking;
USE flight_booking;

-- Airlines Table
CREATE TABLE airlines (
    airline_id INT PRIMARY KEY AUTO_INCREMENT,
    airline_name VARCHAR(100),
    country VARCHAR(100)
);

-- Flights Table
CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    airline_id INT,
    flight_number VARCHAR(20),
    origin VARCHAR(100),
    destination VARCHAR(100),
    total_seats INT,
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id)
);

-- Passengers Table
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_name VARCHAR(100),
    email VARCHAR(100)
);

-- Bookings Table
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT,
    passenger_id INT,
    seats_booked INT,
    booking_date DATE,
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id)
);

-- Airlines
INSERT INTO airlines (airline_name, country) VALUES
('IndiGo', 'India'),
('Air India', 'India'),
('Emirates', 'UAE');

-- Flights
INSERT INTO flights (airline_id, flight_number, origin, destination, total_seats) VALUES
(1, '6E101', 'Delhi', 'Mumbai', 180),
(1, '6E202', 'Chennai', 'Bangalore', 160),
(2, 'AI301', 'Delhi', 'Dubai', 200),
(3, 'EK501', 'Dubai', 'London', 250);

-- Passengers
INSERT INTO passengers (passenger_name, email) VALUES
('Ravi Kumar', 'ravi@example.com'),
('Sneha Rao', 'sneha@example.com'),
('Amit Shah', 'amit@example.com'),
('Divya Patel', 'divya@example.com');

-- Bookings
INSERT INTO bookings (flight_id, passenger_id, seats_booked, booking_date) VALUES
(1, 1, 2, '2025-07-25'),
(1, 2, 1, '2025-07-26'),
(2, 1, 1, '2025-07-27'),
(3, 3, 3, '2025-07-28'),
(4, 1, 2, '2025-07-29'),
(4, 2, 2, '2025-07-29'),
(4, 1, 1, '2025-07-30');

-- 1. Total bookings per airline
SELECT 
    a.airline_name,
    COUNT(b.booking_id) AS total_bookings
FROM airlines a
JOIN flights f ON a.airline_id = f.airline_id
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY a.airline_name;

-- 2. Most frequent flyers (count bookings)
SELECT 
    p.passenger_name,
    COUNT(b.booking_id) AS total_flights
FROM passengers p
JOIN bookings b ON p.passenger_id = b.passenger_id
GROUP BY p.passenger_name
ORDER BY total_flights DESC;

-- 3. Flights with avg occupancy > 80%
SELECT 
    f.flight_number,
    f.total_seats,
    AVG(b.seats_booked) AS avg_seats_booked,
    (AVG(b.seats_booked) / f.total_seats) * 100 AS avg_occupancy
FROM flights f
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY f.flight_id, f.flight_number, f.total_seats
HAVING (AVG(b.seats_booked) / f.total_seats) * 100 > 80;

-- 4. INNER JOIN: bookings ↔ flights ↔ passengers
SELECT 
    b.booking_id,
    p.passenger_name,
    f.flight_number,
    f.origin,
    f.destination,
    b.seats_booked
FROM bookings b
INNER JOIN passengers p ON b.passenger_id = p.passenger_id
INNER JOIN flights f ON b.flight_id = f.flight_id;

-- 5. RIGHT JOIN: airlines ↔ flights
SELECT 
    a.airline_name,
    f.flight_number,
    f.origin,
    f.destination
FROM airlines a
RIGHT JOIN flights f ON a.airline_id = f.airline_id;

-- 6. SELF JOIN: passengers who flew same routes
SELECT 
    p1.passenger_name AS passenger_1,
    p2.passenger_name AS passenger_2,
    f1.origin,
    f1.destination
FROM bookings b1
JOIN flights f1 ON b1.flight_id = f1.flight_id
JOIN passengers p1 ON b1.passenger_id = p1.passenger_id

JOIN bookings b2 ON f1.origin = (SELECT origin FROM flights WHERE flight_id = b2.flight_id)
                AND f1.destination = (SELECT destination FROM flights WHERE flight_id = b2.flight_id)
                AND b1.passenger_id < b2.passenger_id

JOIN passengers p2 ON b2.passenger_id = p2.passenger_id;
