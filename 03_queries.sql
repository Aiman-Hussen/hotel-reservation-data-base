USE hotel_reservation_db;
SELECT * FROM guests;
USE hotel_reservation_db;

-- =========================================================
-- 1. BASIC SELECT QUERIES (Read Operations)
-- =========================================================

-- List all guests
SELECT * FROM guests;

-- List all available rooms with their room type and nightly rate
SELECT
    r.room_number,
    r.floor_number,
    rt.type_name,
    rt.max_guests,
    rt.nightly_rate,
    r.status
FROM rooms r
JOIN room_types rt ON r.room_type_id = rt.room_type_id
WHERE r.status = 'available'
ORDER BY r.room_number;

-- =========================================================
-- 2. MULTI-TABLE JOINS (Full Reservation Overview)
-- =========================================================

-- Show complete booking details: guest, room, dates, and payment status
SELECT
    b.booking_id,
    g.full_name AS guest_name,
    r.room_number,
    rt.type_name AS room_type,
    b.check_in_date,
    b.check_out_date,
    b.status AS booking_status,
    b.total_amount,
    COALESCE(p.status, 'unpaid') AS payment_status
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
JOIN booking_rooms br ON b.booking_id = br.booking_id
JOIN rooms r ON br.room_id = r.room_id
JOIN room_types rt ON r.room_type_id = rt.room_type_id
LEFT JOIN payments p ON b.booking_id = p.booking_id
ORDER BY b.check_in_date;

-- =========================================================
-- 3. AGGREGATIONS & REPORTING (GROUP BY, COUNT, SUM)
-- =========================================================

-- Count rooms by current status
SELECT
    status,
    COUNT(*) AS total_rooms
FROM rooms
GROUP BY status;

-- Total completed revenue grouped by payment method
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_revenue
FROM payments
WHERE status = 'completed'
GROUP BY payment_method;

-- Total spending per guest
SELECT
    g.guest_id,
    g.full_name,
    COUNT(b.booking_id) AS total_bookings,
    COALESCE(SUM(b.total_amount), 0.00) AS total_spent
FROM guests g
LEFT JOIN bookings b ON g.guest_id = b.guest_id
GROUP BY g.guest_id, g.full_name
ORDER BY total_spent DESC;

-- =========================================================
-- 4. UPDATE & DELETE OPERATIONS (CRUD Demonstration)
-- =========================================================

-- Update room 202 from 'cleaning' to 'available'
UPDATE rooms
SET status = 'available'
WHERE room_number = '202';

-- Verify the update
SELECT room_number, status FROM rooms WHERE room_number = '202';

-- Insert a temporary room and delete it to demonstrate DELETE safely
INSERT INTO rooms (room_type_id, room_number, floor_number, status)
VALUES (1, '999', 9, 'maintenance');

DELETE FROM rooms
WHERE room_number = '999';

