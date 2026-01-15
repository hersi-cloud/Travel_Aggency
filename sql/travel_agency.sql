-- Database Schema for Travel Agency System
-- Description: This file contains the database structure in SQL (PostgreSQL).

-- Users Table (Customers)
-- Stores registered user data
CREATE TABLE users (
    id SERIAL PRIMARY KEY, -- Unique ID (Auto increment)
    username VARCHAR(100) NOT NULL UNIQUE, -- Username
    email VARCHAR(150) NOT NULL UNIQUE, -- User Email
    password VARCHAR(255) NOT NULL, -- Password (must be hashed)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Creation Time
);

-- Flights Table
-- Stores available flight data
CREATE TABLE flights (
    id SERIAL PRIMARY KEY,
    origin VARCHAR(100) NOT NULL, -- Origin
    destination VARCHAR(100) NOT NULL, -- Destination
    price DECIMAL(10, 2) NOT NULL, -- Ticket Price
    departure_time TIMESTAMP NOT NULL, -- Departure Time
    arrival_time TIMESTAMP NOT NULL -- Arrival Time
);

-- Bookings Table
-- Stores booked tickets
CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id) ON DELETE CASCADE, -- User relation
    flight_id INT REFERENCES flights(id) ON DELETE CASCADE, -- Flight relation
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- Booking Time
    status VARCHAR(50) DEFAULT 'confirmed' -- Ticket Status
);

-- Sample Data
-- Brief sample data
INSERT INTO flights (origin, destination, price, departure_time, arrival_time) VALUES
('Mogadishu', 'Nairobi', 150.00, '2024-05-20 08:00:00', '2024-05-20 10:00:00'),
('Mogadishu', 'Istanbul', 450.00, '2024-05-21 14:00:00', '2024-05-21 22:00:00'),
('Hargeisa', 'Dubai', 300.00, '2024-05-22 06:00:00', '2024-05-22 09:30:00');

-- Messages Table
CREATE TABLE messages (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    message TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Note: Users table now includes phone and passport_number
-- ALTER TABLE users ADD COLUMN phone VARCHAR(20);
-- ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
