USE hotel_reservation_db;
-- 1. Room types
INSERT INTO room_types (type_name, max_guests, nightly_rate) VALUES
    ('Standard', 2, 85.00),
    ('Deluxe', 3, 130.00),
    ('Suite', 4, 210.00);

-- 2. Physical rooms (1 = Standard, 2 = Deluxe, 3 = Suite)
INSERT INTO rooms (room_type_id, room_number, floor_number, status) VALUES
    (1, '101', 1, 'available'),
    (1, '102', 1, 'occupied'),
    (2, '201', 2, 'available'),
    (2, '202', 2, 'cleaning'),
    (3, '301', 3, 'available');

-- 3. Guests
INSERT INTO guests (full_name, email, phone, document_number) VALUES
    ('Charlie Kirk', 'charlie.kirk@example.com', '+1 480 555 0142', 'DOC-1001'),
    ('Aiman Hussen', 'aiman.hussen@example.com', '+49 170 4445566', 'DOC-1002'),
    ('Nihao Lu Zing', 'nihao.luzing@example.com', '+86 138 0013 8000', 'DOC-1003');

-- 4. Bookings
INSERT INTO bookings (guest_id, check_in_date, check_out_date, status, total_amount) VALUES
    (1, '2026-12-15', '2026-12-18', 'confirmed', 255.00),
    (2, '2026-12-10', '2026-12-12', 'checked_in', 260.00),
    (3, '2026-12-20', '2026-12-22', 'pending', 420.00);

-- 5. Rooms linked to bookings
INSERT INTO booking_rooms (booking_id, room_id, nightly_rate_applied) VALUES
    (1, 1, 85.00),
    (2, 2, 130.00),
    (3, 5, 210.00);

-- 6. Payments
INSERT INTO payments (booking_id, amount, payment_method, status) VALUES
    (1, 255.00, 'card', 'completed'),
    (2, 130.00, 'cash', 'completed'),
    (3, 420.00, 'online', 'pending');

