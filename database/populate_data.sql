-- Clear existing data (in reverse order of dependencies)
DELETE FROM reservation_services;
DELETE FROM additional_services;
DELETE FROM payments;
DELETE FROM reservations;
DELETE FROM rooms;
DELETE FROM room_types;
DELETE FROM clients;
DELETE FROM hotels;

-- Reset sequences
ALTER SEQUENCE seq_hotel RESTART START WITH 1;
ALTER SEQUENCE seq_room_type RESTART START WITH 1;
ALTER SEQUENCE seq_room RESTART START WITH 1;
ALTER SEQUENCE seq_client RESTART START WITH 1;
ALTER SEQUENCE seq_reservation RESTART START WITH 1;
ALTER SEQUENCE seq_payment RESTART START WITH 1;
ALTER SEQUENCE seq_service RESTART START WITH 1;
ALTER SEQUENCE seq_reservation_service RESTART START WITH 1;

COMMIT;


-- 1. POPULATE HOTELS (5 hotels in Bucharest chain)
INSERT INTO hotels (name, address, city, star_rating, phone) VALUES
('Grand Plaza Hotel', 'Calea Victoriei 123', 'Bucharest', 5, '0212345678');

INSERT INTO hotels (name, address, city, star_rating, phone) VALUES
('City Center Inn', 'Strada Lipscani 45', 'Bucharest', 4, '0212345679');

INSERT INTO hotels (name, address, city, star_rating, phone) VALUES
('Business Hub Hotel', 'Bulevardul Unirii 78', 'Bucharest', 4, '0212345680');

INSERT INTO hotels (name, address, city, star_rating, phone) VALUES
('Airport Comfort Lodge', 'Soseaua Bucuresti-Ploiesti 210', 'Bucharest', 3, '0212345681');

INSERT INTO hotels (name, address, city, star_rating, phone) VALUES
('Luxury Palace Resort', 'Strada Aviatorilor 50', 'Bucharest', 5, '0212345682');

COMMIT;


-- 2. POPULATE ROOM TYPES (4 types)
INSERT INTO room_types (type_name, capacity, base_price_per_night, description) VALUES
('Single Room', 1, 150.00, 'Cozy room with single bed, ideal for solo travelers. Includes free WiFi, TV, and minibar.');

INSERT INTO room_types (type_name, capacity, base_price_per_night, description) VALUES
('Double Room', 2, 250.00, 'Spacious room with queen bed, perfect for couples. Features city view, work desk, and ensuite bathroom.');

INSERT INTO room_types (type_name, capacity, base_price_per_night, description) VALUES
('Suite', 3, 450.00, 'Luxury suite with separate living area, king bed, and premium amenities. Includes complimentary breakfast.');

INSERT INTO room_types (type_name, capacity, base_price_per_night, description) VALUES
('Deluxe Suite', 4, 750.00, 'Presidential suite with panoramic views, jacuzzi, and concierge service. Ultimate comfort and elegance.');

COMMIT;


-- 3. POPULATE ROOMS (40 rooms across 5 hotels)
-- Grand Plaza Hotel (hotel_id=1) - 10 rooms
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 1, '101', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 1, '102', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 2, '201', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 2, '202', 2, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 2, '203', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 3, '301', 3, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 3, '302', 3, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 4, '401', 4, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 4, '402', 4, 'Maintenance');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(1, 2, '204', 2, 'Available');

-- City Center Inn (hotel_id=2) - 8 rooms
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 1, '101', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 1, '102', 1, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 2, '201', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 2, '202', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 2, '203', 2, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 3, '301', 3, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 3, '302', 3, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(2, 1, '103', 1, 'Available');

-- Business Hub Hotel (hotel_id=3) - 8 rooms
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 1, '101', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 1, '102', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 2, '201', 2, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 2, '202', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 2, '203', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 3, '301', 3, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 2, '204', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(3, 1, '103', 1, 'Maintenance');

-- Airport Comfort Lodge (hotel_id=4) - 6 rooms
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(4, 1, '101', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(4, 1, '102', 1, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(4, 2, '201', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(4, 2, '202', 2, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(4, 2, '203', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(4, 1, '103', 1, 'Available');

-- Luxury Palace Resort (hotel_id=5) - 8 rooms
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 2, '201', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 2, '202', 2, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 3, '301', 3, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 3, '302', 3, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 4, '401', 4, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 4, '402', 4, 'Occupied');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 4, '403', 4, 'Available');
INSERT INTO rooms (hotel_id, room_type_id, room_number, floor, status) VALUES
(5, 3, '303', 3, 'Available');

COMMIT;


-- 4. POPULATE CLIENTS (50 clients - realistic mix)
-- VIP Clients (15 clients - high value, repeat customers)
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Alexander', 'Sterling', 'alex.sterling@email.com', '0722111001', 'VIP', DATE '2023-01-15');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Victoria', 'Blackwood', 'victoria.b@email.com', '0722111002', 'VIP', DATE '2023-02-20');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Sebastian', 'Montague', 'sebastian.m@email.com', '0722111003', 'VIP', DATE '2023-03-10');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Isabella', 'Fitzgerald', 'isabella.f@email.com', '0722111004', 'VIP', DATE '2023-04-05');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Maximilian', 'Ashford', 'max.ashford@email.com', '0722111005', 'VIP', DATE '2023-05-12');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Arabella', 'Hawthorne', 'arabella.h@email.com', '0722111006', 'VIP', DATE '2023-06-18');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Theodore', 'Pembroke', 'theo.pembroke@email.com', '0722111007', 'VIP', DATE '2023-07-22');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Genevieve', 'Lancaster', 'gen.lancaster@email.com', '0722111008', 'VIP', DATE '2023-08-30');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Benedict', 'Whitmore', 'benedict.w@email.com', '0722111009', 'VIP', DATE '2023-09-14');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Evangeline', 'Beaumont', 'eva.beaumont@email.com', '0722111010', 'VIP', DATE '2023-10-08');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Augustus', 'Thornhill', 'augustus.t@email.com', '0722111011', 'VIP', DATE '2023-11-20');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Cordelia', 'Ashworth', 'cordelia.a@email.com', '0722111012', 'VIP', DATE '2023-12-05');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Nathaniel', 'Kingsley', 'nathaniel.k@email.com', '0722111013', 'VIP', DATE '2024-01-16');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Penelope', 'Worthington', 'penelope.w@email.com', '0722111014', 'VIP', DATE '2024-02-28');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Dominic', 'Ravenswood', 'dominic.r@email.com', '0722111015', 'VIP', DATE '2024-03-12');

-- Corporate Clients (20 clients - business travelers)
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Michael', 'Anderson', 'michael.anderson@techcorp.com', '0722222001', 'Corporate', DATE '2024-01-10');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Jennifer', 'Martinez', 'jennifer.m@consulting.com', '0722222002', 'Corporate', DATE '2024-01-22');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Robert', 'Thompson', 'robert.t@finance.com', '0722222003', 'Corporate', DATE '2024-02-05');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Sarah', 'Garcia', 'sarah.garcia@pharma.com', '0722222004', 'Corporate', DATE '2024-02-18');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('David', 'Wilson', 'david.wilson@automotive.com', '0722222005', 'Corporate', DATE '2024-03-01');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Lisa', 'Moore', 'lisa.moore@logistics.com', '0722222006', 'Corporate', DATE '2024-03-15');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('James', 'Taylor', 'james.taylor@engineering.com', '0722222007', 'Corporate', DATE '2024-04-02');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Patricia', 'Lee', 'patricia.lee@marketing.com', '0722222008', 'Corporate', DATE '2024-04-20');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Christopher', 'White', 'chris.white@sales.com', '0722222009', 'Corporate', DATE '2024-05-08');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Amanda', 'Harris', 'amanda.h@realestate.com', '0722222010', 'Corporate', DATE '2024-05-25');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Daniel', 'Clark', 'daniel.clark@law.com', '0722222011', 'Corporate', DATE '2024-06-10');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Michelle', 'Lewis', 'michelle.lewis@medical.com', '0722222012', 'Corporate', DATE '2024-06-28');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Kevin', 'Walker', 'kevin.walker@insurance.com', '0722222013', 'Corporate', DATE '2024-07-15');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Rebecca', 'Hall', 'rebecca.hall@banking.com', '0722222014', 'Corporate', DATE '2024-08-02');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Brian', 'Allen', 'brian.allen@manufacturing.com', '0722222015', 'Corporate', DATE '2024-08-20');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Nicole', 'Young', 'nicole.young@aerospace.com', '0722222016', 'Corporate', DATE '2024-09-05');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Jason', 'King', 'jason.king@energy.com', '0722222017', 'Corporate', DATE '2024-09-22');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Stephanie', 'Wright', 'stephanie.w@retail.com', '0722222018', 'Corporate', DATE '2024-10-10');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Andrew', 'Scott', 'andrew.scott@telecom.com', '0722222019', 'Corporate', DATE '2024-10-28');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Karen', 'Green', 'karen.green@hospitality.com', '0722222020', 'Corporate', DATE '2024-11-15');

-- Standard Clients (15 clients - occasional travelers)
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Emily', 'Johnson', 'emily.johnson@email.com', '0722333001', 'Standard', DATE '2024-06-10');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('William', 'Brown', 'william.brown@email.com', '0722333002', 'Standard', DATE '2024-06-25');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Olivia', 'Davis', 'olivia.davis@email.com', '0722333003', 'Standard', DATE '2024-07-08');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Lucas', 'Miller', 'lucas.miller@email.com', '0722333004', 'Standard', DATE '2024-07-22');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Sophia', 'Wilson', 'sophia.wilson@email.com', '0722333005', 'Standard', DATE '2024-08-05');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Ethan', 'Moore', 'ethan.moore@email.com', '0722333006', 'Standard', DATE '2024-08-19');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Ava', 'Taylor', 'ava.taylor@email.com', '0722333007', 'Standard', DATE '2024-09-02');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Noah', 'Anderson', 'noah.anderson@email.com', '0722333008', 'Standard', DATE '2024-09-16');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Mia', 'Thomas', 'mia.thomas@email.com', '0722333009', 'Standard', DATE '2024-10-01');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Liam', 'Jackson', 'liam.jackson@email.com', '0722333010', 'Standard', DATE '2024-10-15');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Emma', 'White', 'emma.white@email.com', '0722333011', 'Standard', DATE '2024-10-29');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Oliver', 'Harris', 'oliver.harris@email.com', '0722333012', 'Standard', DATE '2024-11-12');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Charlotte', 'Martin', 'charlotte.martin@email.com', '0722333013', 'Standard', DATE '2024-11-26');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Benjamin', 'Thompson', 'benjamin.t@email.com', '0722333014', 'Standard', DATE '2024-12-05');
INSERT INTO clients (first_name, last_name, email, phone, client_type, registration_date) VALUES
('Amelia', 'Garcia', 'amelia.garcia@email.com', '0722333015', 'Standard', DATE '2024-12-10');

COMMIT;


-- 5. POPULATE RESERVATIONS (50 reservations - realistic distribution)
-- Past reservations - CheckedOut (20 reservations)
-- September 2024
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(1, 8, DATE '2024-09-05', DATE '2024-09-10', 4, 'CheckedOut', TIMESTAMP '2024-08-30 14:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(16, 19, DATE '2024-09-12', DATE '2024-09-14', 1, 'CheckedOut', TIMESTAMP '2024-09-08 10:15:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(21, 11, DATE '2024-09-18', DATE '2024-09-20', 1, 'CheckedOut', TIMESTAMP '2024-09-14 16:20:00');

-- October 2024
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(2, 35, DATE '2024-10-01', DATE '2024-10-06', 3, 'CheckedOut', TIMESTAMP '2024-09-25 11:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(17, 3, DATE '2024-10-08', DATE '2024-10-10', 2, 'CheckedOut', TIMESTAMP '2024-10-03 14:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(3, 13, DATE '2024-10-15', DATE '2024-10-18', 2, 'CheckedOut', TIMESTAMP '2024-10-10 09:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(22, 26, DATE '2024-10-20', DATE '2024-10-22', 1, 'CheckedOut', TIMESTAMP '2024-10-16 13:20:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(4, 33, DATE '2024-10-25', DATE '2024-10-28', 2, 'CheckedOut', TIMESTAMP '2024-10-20 15:00:00');

-- November 2024
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(5, 7, DATE '2024-11-02', DATE '2024-11-08', 3, 'CheckedOut', TIMESTAMP '2024-10-28 10:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(18, 21, DATE '2024-11-10', DATE '2024-11-12', 2, 'CheckedOut', TIMESTAMP '2024-11-05 16:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(23, 1, DATE '2024-11-15', DATE '2024-11-17', 1, 'CheckedOut', TIMESTAMP '2024-11-10 11:15:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(6, 36, DATE '2024-11-18', DATE '2024-11-23', 4, 'CheckedOut', TIMESTAMP '2024-11-13 14:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(19, 14, DATE '2024-11-20', DATE '2024-11-22', 2, 'CheckedOut', TIMESTAMP '2024-11-15 09:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(24, 27, DATE '2024-11-25', DATE '2024-11-27', 2, 'CheckedOut', TIMESTAMP '2024-11-20 13:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(7, 4, DATE '2024-11-28', DATE '2024-12-02', 2, 'CheckedOut', TIMESTAMP '2024-11-23 15:20:00');

-- Early December 2024
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(20, 31, DATE '2024-12-01', DATE '2024-12-04', 3, 'CheckedOut', TIMESTAMP '2024-11-26 10:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(25, 18, DATE '2024-12-03', DATE '2024-12-05', 1, 'CheckedOut', TIMESTAMP '2024-11-28 14:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(8, 37, DATE '2024-12-05', DATE '2024-12-09', 3, 'CheckedOut', TIMESTAMP '2024-12-01 11:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(26, 10, DATE '2024-12-08', DATE '2024-12-11', 2, 'CheckedOut', TIMESTAMP '2024-12-03 16:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(9, 22, DATE '2024-12-10', DATE '2024-12-13', 2, 'CheckedOut', TIMESTAMP '2024-12-05 09:30:00');

-- Current reservations - CheckedIn (15 reservations)
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(10, 12, DATE '2024-12-14', DATE '2024-12-20', 1, 'CheckedIn', TIMESTAMP '2024-12-10 10:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(27, 4, DATE '2024-12-15', DATE '2024-12-19', 2, 'CheckedIn', TIMESTAMP '2024-12-11 14:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(11, 15, DATE '2024-12-16', DATE '2024-12-21', 2, 'CheckedIn', TIMESTAMP '2024-12-12 09:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(28, 24, DATE '2024-12-16', DATE '2024-12-22', 1, 'CheckedIn', TIMESTAMP '2024-12-13 16:20:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(12, 32, DATE '2024-12-17', DATE '2024-12-23', 2, 'CheckedIn', TIMESTAMP '2024-12-14 11:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(1, 7, DATE '2024-12-17', DATE '2024-12-24', 3, 'CheckedIn', TIMESTAMP '2024-12-14 15:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(29, 30, DATE '2024-12-18', DATE '2024-12-22', 2, 'CheckedIn', TIMESTAMP '2024-12-15 10:15:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(13, 36, DATE '2024-12-18', DATE '2024-12-25', 4, 'CheckedIn', TIMESTAMP '2024-12-15 14:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(30, 2, DATE '2024-12-19', DATE '2024-12-23', 1, 'CheckedIn', TIMESTAMP '2024-12-16 09:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(3, 16, DATE '2024-12-19', DATE '2024-12-24', 3, 'CheckedIn', TIMESTAMP '2024-12-16 13:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(31, 23, DATE '2024-12-19', DATE '2024-12-22', 2, 'CheckedIn', TIMESTAMP '2024-12-17 11:20:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(14, 38, DATE '2024-12-19', DATE '2024-12-26', 3, 'CheckedIn', TIMESTAMP '2024-12-17 15:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(32, 5, DATE '2024-12-19', DATE '2024-12-23', 2, 'CheckedIn', TIMESTAMP '2024-12-18 10:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(15, 20, DATE '2024-12-19', DATE '2024-12-24', 2, 'CheckedIn', TIMESTAMP '2024-12-18 14:15:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(33, 34, DATE '2024-12-19', DATE '2024-12-22', 2, 'CheckedIn', TIMESTAMP '2024-12-18 16:45:00');

-- Future reservations - Confirmed (12 reservations)
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(34, 10, DATE '2024-12-25', DATE '2024-12-30', 2, 'Confirmed', TIMESTAMP '2024-12-18 10:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(35, 1, DATE '2024-12-26', DATE '2024-12-29', 1, 'Confirmed', TIMESTAMP '2024-12-19 11:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(4, 6, DATE '2024-12-27', DATE '2025-01-02', 3, 'Confirmed', TIMESTAMP '2024-12-19 14:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(36, 25, DATE '2024-12-28', DATE '2024-12-31', 2, 'Confirmed', TIMESTAMP '2024-12-19 16:20:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(37, 29, DATE '2025-01-02', DATE '2025-01-07', 2, 'Confirmed', TIMESTAMP '2024-12-19 09:15:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(5, 35, DATE '2025-01-05', DATE '2025-01-11', 3, 'Confirmed', TIMESTAMP '2024-12-19 13:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(38, 17, DATE '2025-01-08', DATE '2025-01-12', 3, 'Confirmed', TIMESTAMP '2024-12-19 15:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(39, 3, DATE '2025-01-10', DATE '2025-01-15', 2, 'Confirmed', TIMESTAMP '2024-12-19 10:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(6, 8, DATE '2025-01-15', DATE '2025-01-22', 4, 'Confirmed', TIMESTAMP '2024-12-19 12:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(40, 19, DATE '2025-01-20', DATE '2025-01-24', 1, 'Confirmed', TIMESTAMP '2024-12-19 14:45:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(41, 28, DATE '2025-02-01', DATE '2025-02-05', 2, 'Confirmed', TIMESTAMP '2024-12-19 16:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(42, 39, DATE '2025-02-10', DATE '2025-02-15', 3, 'Confirmed', TIMESTAMP '2024-12-19 17:15:00');

-- Cancelled reservations (3 reservations)
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(43, 13, DATE '2024-12-20', DATE '2024-12-24', 2, 'Cancelled', TIMESTAMP '2024-12-15 13:00:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(44, 9, DATE '2024-12-22', DATE '2024-12-26', 4, 'Cancelled', TIMESTAMP '2024-12-17 15:30:00');
INSERT INTO reservations (client_id, room_id, check_in_date, check_out_date, number_of_guests, status, created_at) VALUES
(45, 26, DATE '2025-01-03', DATE '2025-01-06', 1, 'Cancelled', TIMESTAMP '2024-12-19 11:00:00');

COMMIT;


-- 6. POPULATE PAYMENTS (45 payments - for CheckedOut, CheckedIn, and some Confirmed)
-- Payments for CheckedOut reservations (all 20)
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(1, 3750.00, TIMESTAMP '2024-09-05 15:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(2, 300.00, TIMESTAMP '2024-09-12 10:30:00', 'Cash', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(3, 300.00, TIMESTAMP '2024-09-18 11:00:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(4, 2250.00, TIMESTAMP '2024-10-01 12:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(5, 500.00, TIMESTAMP '2024-10-08 09:45:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(6, 750.00, TIMESTAMP '2024-10-15 14:15:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(7, 300.00, TIMESTAMP '2024-10-20 10:00:00', 'Cash', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(8, 500.00, TIMESTAMP '2024-10-25 11:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(9, 2700.00, TIMESTAMP '2024-11-02 13:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(10, 500.00, TIMESTAMP '2024-11-10 15:30:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(11, 300.00, TIMESTAMP '2024-11-15 09:15:00', 'Cash', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(12, 3750.00, TIMESTAMP '2024-11-18 12:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(13, 500.00, TIMESTAMP '2024-11-20 10:45:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(14, 500.00, TIMESTAMP '2024-11-25 14:00:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(15, 1000.00, TIMESTAMP '2024-11-28 11:20:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(16, 1350.00, TIMESTAMP '2024-12-01 13:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(17, 300.00, TIMESTAMP '2024-12-03 09:00:00', 'Cash', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(18, 2250.00, TIMESTAMP '2024-12-05 15:15:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(19, 500.00, TIMESTAMP '2024-12-08 10:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(20, 750.00, TIMESTAMP '2024-12-10 12:45:00', 'Card', 'Processed');

-- Payments for CheckedIn reservations (all 15)
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(21, 900.00, TIMESTAMP '2024-12-14 11:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(22, 1000.00, TIMESTAMP '2024-12-15 10:30:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(23, 1250.00, TIMESTAMP '2024-12-16 14:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(24, 1500.00, TIMESTAMP '2024-12-16 09:15:00', 'Cash', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(25, 1500.00, TIMESTAMP '2024-12-17 13:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(26, 3150.00, TIMESTAMP '2024-12-17 11:45:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(27, 1000.00, TIMESTAMP '2024-12-18 15:00:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(28, 5250.00, TIMESTAMP '2024-12-18 10:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(29, 600.00, TIMESTAMP '2024-12-19 12:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(30, 2250.00, TIMESTAMP '2024-12-19 09:00:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(31, 750.00, TIMESTAMP '2024-12-19 14:15:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(32, 3150.00, TIMESTAMP '2024-12-19 11:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(33, 1000.00, TIMESTAMP '2024-12-19 15:30:00', 'Cash', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(34, 1250.00, TIMESTAMP '2024-12-19 10:45:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(35, 500.00, TIMESTAMP '2024-12-19 13:00:00', 'Transfer', 'Processed');

-- Payments for some Confirmed reservations (7 processed, 3 pending)
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(36, 1250.00, TIMESTAMP '2024-12-18 11:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(37, 450.00, TIMESTAMP '2024-12-19 12:00:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(38, 2700.00, TIMESTAMP '2024-12-19 14:30:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(39, 750.00, TIMESTAMP '2024-12-19 16:45:00', 'Card', 'Pending');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(40, 1250.00, TIMESTAMP '2024-12-19 10:15:00', 'Transfer', 'Pending');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(41, 2700.00, TIMESTAMP '2024-12-19 13:45:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(42, 2250.00, TIMESTAMP '2024-12-19 15:00:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(43, 600.00, TIMESTAMP '2024-12-19 16:30:00', 'Transfer', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(44, 5250.00, TIMESTAMP '2024-12-19 11:45:00', 'Card', 'Processed');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(47, 1500.00, TIMESTAMP '2024-12-19 14:00:00', 'Card', 'Pending');

-- Refunded payments for cancelled reservations
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(48, 1000.00, TIMESTAMP '2024-12-15 14:00:00', 'Card', 'Refunded');
INSERT INTO payments (reservation_id, amount, payment_date, payment_method, status) VALUES
(49, 3000.00, TIMESTAMP '2024-12-17 16:30:00', 'Transfer', 'Refunded');

COMMIT;


-- 7. POPULATE ADDITIONAL SERVICES (per hotel)
-- Services for Grand Plaza Hotel (hotel_id=1)
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(1, 'Breakfast Buffet', 35.00, 'Continental breakfast with hot and cold dishes, fresh pastries, and premium coffee.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(1, 'Spa Treatment', 120.00, 'Relaxing massage and wellness package including sauna access.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(1, 'Airport Transfer', 50.00, 'Private car service to and from Henri Coanda Airport.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(1, 'Late Checkout', 40.00, 'Extend your stay until 6 PM without additional night charge.');

-- Services for City Center Inn (hotel_id=2)
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(2, 'Breakfast Buffet', 25.00, 'Simple continental breakfast with coffee and tea.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(2, 'Parking', 20.00, 'Secure underground parking space for 24 hours.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(2, 'City Tour', 80.00, 'Guided 4-hour walking tour of Bucharest Old Town.');

-- Services for Business Hub Hotel (hotel_id=3)
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(3, 'Business Breakfast', 30.00, 'Quick breakfast with coffee, pastries, and fresh juice.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(3, 'Meeting Room', 150.00, 'Conference room rental for 4 hours with projector and WiFi.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(3, 'Laundry Service', 25.00, 'Express laundry and ironing service within 24 hours.');

-- Services for Airport Comfort Lodge (hotel_id=4)
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(4, 'Continental Breakfast', 20.00, 'Basic breakfast with bread, coffee, and yogurt.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(4, 'Airport Shuttle', 15.00, 'Shared shuttle bus to airport, departures every hour.');

-- Services for Luxury Palace Resort (hotel_id=5)
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(5, 'Gourmet Breakfast', 45.00, 'Premium breakfast with champagne, smoked salmon, and artisan breads.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(5, 'Private Butler', 200.00, 'Personal butler service for 24 hours including concierge assistance.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(5, 'Spa Day Package', 250.00, 'Full day spa access with massage, facial, and pool.');
INSERT INTO additional_services (hotel_id, service_name, price, description) VALUES
(5, 'Luxury Car Service', 120.00, 'Premium vehicle with chauffeur for city transfers.');

COMMIT;


-- 8. POPULATE RESERVATION_SERVICES (30+ services across various reservations)
-- Services for CheckedOut reservations
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(1, 13, 5, 225.00);  -- 5 gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(1, 15, 1, 250.00);  -- spa day package
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(1, 16, 1, 120.00);  -- luxury car service

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(4, 13, 5, 225.00);  -- gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(4, 14, 1, 200.00);  -- private butler

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(6, 5, 3, 75.00);  -- 3 breakfasts at City Center Inn

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(9, 1, 6, 210.00);  -- 6 breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(9, 2, 1, 120.00);  -- spa treatment
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(9, 3, 2, 100.00);  -- airport transfers

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(12, 13, 5, 225.00);  -- gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(12, 15, 1, 250.00);  -- spa day

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(15, 1, 4, 140.00);  -- breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(15, 4, 1, 40.00);  -- late checkout

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(16, 13, 3, 135.00);  -- gourmet breakfasts

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(18, 13, 4, 180.00);  -- gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(18, 16, 1, 120.00);  -- luxury car

-- Services for CheckedIn reservations
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(21, 5, 6, 150.00);  -- 6 breakfasts

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(22, 1, 4, 140.00);  -- breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(22, 4, 1, 40.00);  -- late checkout

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(23, 8, 5, 150.00);  -- business breakfasts

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(25, 8, 6, 180.00);  -- business breakfasts

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(26, 1, 7, 245.00);  -- breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(26, 2, 2, 240.00);  -- 2 spa treatments
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(26, 3, 2, 100.00);  -- airport transfers

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(28, 13, 7, 315.00);  -- gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(28, 14, 1, 200.00);  -- private butler
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(28, 15, 1, 250.00);  -- spa day

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(30, 16, 5, 600.00);  -- luxury car service multiple times

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(32, 13, 7, 315.00);  -- gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(32, 16, 1, 120.00);  -- luxury car

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(34, 5, 5, 125.00);  -- breakfasts

-- Services for Confirmed future reservations
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(36, 1, 5, 175.00);  -- pre-booked breakfasts

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(38, 1, 6, 210.00);  -- breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(38, 3, 2, 100.00);  -- airport transfers

INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(41, 13, 6, 270.00);  -- gourmet breakfasts
INSERT INTO reservation_services (reservation_id, service_id, quantity, total_price) VALUES
(41, 15, 1, 250.00);  -- spa day

COMMIT;
