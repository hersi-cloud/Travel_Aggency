-- Add phone and passport_number to users table
ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);

-- Create messages table
CREATE TABLE messages (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    message TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Payment Integration Columns
ALTER TABLE bookings ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE bookings ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE bookings ADD COLUMN paid_amount DECIMAL(10, 2);
ALTER TABLE bookings ALTER COLUMN status SET DEFAULT 'pending_payment';
