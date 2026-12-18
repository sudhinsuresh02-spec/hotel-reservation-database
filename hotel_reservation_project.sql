CREATE SCHEMA hotel_reservation;
USE hotel_reservation;
SET sql_safe_updates = 0;
-- Create the guest table: stores one row for each hotel guest
CREATE TABLE guest (
    guest_id      INT AUTO_INCREMENT PRIMARY KEY,
    title         VARCHAR(10),
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    phone_number  VARCHAR(20) NOT NULL,
    city          VARCHAR(50) NOT NULL,
    country       VARCHAR(50) NOT NULL
);


-- Create the room_type table: one row for each kind of room (Single, Double, Suite)
CREATE TABLE room_type (
    type_id          INT AUTO_INCREMENT PRIMARY KEY,
    type_name        VARCHAR(30) NOT NULL UNIQUE,
    price_per_night  DECIMAL(10, 2) NOT NULL,
    max_guests       INT NOT NULL
);


-- Create the room table: one row for each physical room in the hotel
CREATE TABLE room (
    room_id      INT AUTO_INCREMENT PRIMARY KEY,
    room_number  VARCHAR(10) NOT NULL UNIQUE,
    floor        INT NOT NULL,
    type_id      INT NOT NULL,
    FOREIGN KEY (type_id) REFERENCES room_type(type_id) );
    
    -- Create the booking table: one row for each room booking made by a guest
CREATE TABLE booking (
    booking_id      INT AUTO_INCREMENT PRIMARY KEY,
    guest_id        INT NOT NULL,
    room_id         INT NOT NULL,
    check_in_date   DATE NOT NULL,
    check_out_date  DATE NOT NULL ,
    num_guests      INT NOT NULL,
    booking_date    DATE NOT NULL,
    status          VARCHAR(20) DEFAULT 'CONFIRMED',
    FOREIGN KEY (guest_id) REFERENCES guest(guest_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

-- Create the payment table: one row for each payment made for a booking
CREATE TABLE payment (
    payment_id      INT AUTO_INCREMENT PRIMARY KEY,
    booking_id      INT NOT NULL,
    amount          DECIMAL(10, 2) NOT NULL,
    payment_date    DATE NOT NULL,
    payment_method  VARCHAR(30) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
);

SHOW TABLES;

-- Add the three room types the hotel offers, with price and capacity
INSERT INTO room_type (type_name, price_per_night, max_guests)
VALUES
('Single', 40.00, 1),
('Double', 60.00, 2),
('Suite',  80.00, 4);

SELECT * FROM room_type;

INSERT INTO guest (title, first_name,last_name, email, phone_number, city, country)
VALUES 
('Mr', 'john', 'doe', 'john.doe@example.com','+44 7700900001','london','uk'),
('ms', 'lakshmi', 'sree', 'lakshmi.sree@examplw.com', '+91 9745050012', 'kochi', 'india'),
('ms', 'sowmya', 'kedari', 'sowmya.kedari@example.com', '+91 6383867809', 'hyderabad', 'india'),
('Mr', 'Asif',     'Ali',     'asif.ali@example.com',       '+91 9000000004', 'Kochi',      'India'),
('Mr', 'Patrick',  'Jane',    'patrick.jane@example.com',   '+1 5550000005',  'Sacramento', 'USA'),
('Ms', 'Teresa',   'Lisbon',  'teresa.lisbon@example.com',  '+1 5550000006',  'Austin',     'USA'),
(NULL, 'Samuel',   'Willis',  'samuel.willis@example.com',  '+44 7700900007', 'Manchester', 'UK'),
('Ms', 'Gowri',    'Lakshmi', 'gowri.lakshmi@example.com',  '+91 9000000008', 'Bangalore',  'India'),
('Dr', 'Immanuel', 'Paul',    'immanuel.paul@example.com',  '+49 1510000009', 'Berlin',     'Germany'),
(NULL, 'Steve',    'Jacobs',  'steve.jacobs@example.com',   '+49 1510000010', 'Munich',     'Germany');

-- Add 15 rooms over 5 floors (type_id: 1 = Single, 2 = Double, 3 = Suite)
INSERT INTO room (room_number, floor, type_id)
VALUES
('101', 1, 1),
('102', 1, 1),
('103', 1, 2),
('201', 2, 1),
('202', 2, 2),
('203', 2, 2),
('301', 3, 1),
('302', 3, 2),
('303', 3, 2),
('401', 4, 2),
('402', 4, 2),
('403', 4, 3),
('501', 5, 3),
('502', 5, 3),
('503', 5, 3);

SELECT * FROM room;

-- Add 12 sample bookings (past, upcoming and cancelled)
INSERT INTO booking (guest_id, room_id, check_in_date, check_out_date, num_guests, booking_date, status)
VALUES
(1,  3,  '2026-11-02', '2026-11-05', 2, '2026-10-15', 'Completed'),
(2,  1,  '2026-11-10', '2026-11-12', 1, '2026-10-20', 'Completed'),
(3,  12, '2026-11-20', '2026-11-23', 4, '2026-11-01', 'Completed'),
(4,  5,  '2026-12-01', '2026-12-03', 2, '2026-11-15', 'Completed'),
(5,  13, '2026-12-18', '2026-12-22', 3, '2026-11-25', 'Confirmed'),
(6,  2,  '2026-12-19', '2026-12-21', 1, '2026-12-01', 'Confirmed'),
(2,  10, '2026-12-24', '2026-12-27', 2, '2026-12-05', 'Confirmed'),
(7,  4,  '2026-12-28', '2026-12-30', 1, '2026-12-08', 'Cancelled'),
(8,  15, '2026-12-30', '2027-01-02', 4, '2026-12-10', 'Confirmed'),
(9,  8,  '2027-01-05', '2027-01-08', 2, '2026-12-12', 'Confirmed'),
(1,  11, '2027-01-10', '2027-01-12', 1, '2026-12-13', 'Confirmed'),
(4,  6,  '2027-01-15', '2027-01-18', 2, '2026-12-14', 'Cancelled');

SELECT * FROM booking;

-- Add sample payments (full payments, deposits, and one booking paid in two parts)
INSERT INTO payment (booking_id, amount, payment_date, payment_method)
VALUES
(1,  180.00, '2026-11-05', 'Credit Card'),
(2,   80.00, '2026-11-12', 'Cash'),
(3,  100.00, '2026-11-01', 'Credit Card'),
(3,  140.00, '2026-11-23', 'Credit Card'),
(4,  120.00, '2026-12-03', 'PayPal'),
(5,  100.00, '2026-11-25', 'Credit Card'),
(6,   80.00, '2026-12-01', 'Debit Card'),
(7,   60.00, '2026-12-05', 'PayPal'),
(9,  240.00, '2026-12-10', 'Credit Card'),
(10,  50.00, '2026-12-12', 'Cash');

SELECT * FROM payment;

-- Business question: which guests come from India?
SELECT *
FROM guest
WHERE country = 'India';

-- Business question: list all rooms, highest floor first (for the housekeeping plan)
SELECT *
FROM room
ORDER BY floor DESC;

-- Business question: which bookings were cancelled?
SELECT *
FROM booking
WHERE status = 'Cancelled';

-- Business question: how many guests come from each country?
SELECT country, COUNT(*) AS guest_count
FROM guest
GROUP BY country;


-- Business question: show each booking with the guest's name and dates
SELECT booking.booking_id, guest.first_name, guest.last_name,
       booking.check_in_date, booking.check_out_date, booking.status
FROM booking
INNER JOIN guest ON booking.guest_id = guest.guest_id;


-- Business question: which guests have never made a booking? (for a marketing offer)
SELECT guest.guest_id, guest.first_name, guest.last_name, guest.email
FROM guest
LEFT JOIN booking ON guest.guest_id = booking.guest_id
WHERE booking.booking_id IS NULL;

-- Business question: remove a cancelled booking that has no payment
DELETE FROM booking
WHERE booking_id = 12;
-- Check that booking 12 was deleted
SELECT * FROM booking;

-- Business question: total money received per payment method
SELECT payment_method, COUNT(*) AS number_of_payments, SUM(amount) AS total_received
FROM payment
GROUP BY payment_method
ORDER BY total_received DESC;

-- Business question: list each booking with guest name and room number (front desk view)
SELECT booking.booking_id, guest.first_name, guest.last_name,
       room.room_number, booking.check_in_date, booking.status
FROM booking
INNER JOIN guest ON booking.guest_id = guest.guest_id
INNER JOIN room  ON booking.room_id  = room.room_id;

-- Business question: correct a guest's misspelled email address
UPDATE guest
SET email = 'lakshmi.sree@example.com'
WHERE guest_id = 2;

-- Business question: which guests have booked more than once? (loyalty programme)
SELECT guest.first_name, guest.last_name, COUNT(booking.booking_id) AS total_bookings
FROM guest
INNER JOIN booking ON guest.guest_id = booking.guest_id
GROUP BY guest.guest_id, guest.first_name, guest.last_name
HAVING COUNT(booking.booking_id) > 1;


-- Index to speed up searching bookings by arrival date
CREATE INDEX idx_booking_check_in ON booking(check_in_date);

-- Check that the index exists
SHOW INDEX FROM booking;
