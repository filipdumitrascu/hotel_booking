-- Drop tables (reverse dependency order)
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE reservation_services CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE additional_services CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE payments CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE reservations CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE rooms CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE room_types CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE clients CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE hotels CASCADE CONSTRAINTS';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

-- Drop sequences
BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_hotel';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_room_type';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_room';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_client';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_reservation';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_payment';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_service';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP SEQUENCE seq_reservation_service';
EXCEPTION
   WHEN OTHERS THEN NULL;
END;
/

-- CREATE sequences
CREATE SEQUENCE seq_hotel START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_room_type START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_room START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_client START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_reservation START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_payment START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_service START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_reservation_service START WITH 1 INCREMENT BY 1;

-- 1. hotels
CREATE TABLE hotels (
   hotel_id NUMBER PRIMARY KEY,
   name VARCHAR2(100) NOT NULL,
   address VARCHAR2(200) NOT NULL,
   city VARCHAR2(50) NOT NULL,
   star_rating NUMBER(1) NOT NULL,
   phone VARCHAR2(15),
   CONSTRAINT chk_star_rating CHECK (star_rating BETWEEN 1 AND 5)
);

-- 2. room types
CREATE TABLE room_types (
   room_type_id NUMBER PRIMARY KEY,
   type_name VARCHAR2(50) NOT NULL,
   capacity NUMBER(2) NOT NULL,
   base_price_per_night NUMBER(10,2) NOT NULL,
   description VARCHAR2(2000),
   CONSTRAINT chk_capacity CHECK (capacity > 0),
   CONSTRAINT chk_base_price CHECK (base_price_per_night > 0)
);

-- 3. rooms
CREATE TABLE rooms (
   room_id NUMBER PRIMARY KEY,
   hotel_id NUMBER NOT NULL,
   room_type_id NUMBER NOT NULL,
   room_number VARCHAR2(10) NOT NULL,
   floor NUMBER(2) NOT NULL,
   status VARCHAR2(20) DEFAULT 'Available',
   CONSTRAINT fk_rooms_hotel FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id),
   CONSTRAINT fk_rooms_type FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id),
   CONSTRAINT uk_room_hotel UNIQUE (hotel_id, room_number),
   CONSTRAINT chk_room_status CHECK (status IN ('Available', 'Occupied', 'Maintenance'))
);

-- 4. clients
CREATE TABLE clients (
   client_id NUMBER PRIMARY KEY,
   first_name VARCHAR2(50) NOT NULL,
   last_name VARCHAR2(50) NOT NULL,
   email VARCHAR2(100) NOT NULL UNIQUE,
   phone VARCHAR2(15),
   registration_date DATE DEFAULT SYSDATE,
   client_type VARCHAR2(20) DEFAULT 'Standard',
   CONSTRAINT chk_client_type CHECK (client_type IN ('Standard', 'VIP', 'Corporate'))
);

-- 5. reservations
CREATE TABLE reservations (
   reservation_id NUMBER PRIMARY KEY,
   client_id NUMBER NOT NULL,
   room_id NUMBER NOT NULL,
   check_in_date DATE NOT NULL,
   check_out_date DATE NOT NULL,
   number_of_guests NUMBER(2) NOT NULL,
   total_price NUMBER(10,2),
   status VARCHAR2(20) DEFAULT 'Confirmed',
   created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
   CONSTRAINT fk_reservations_client FOREIGN KEY (client_id) REFERENCES clients(client_id),
   CONSTRAINT fk_reservations_room FOREIGN KEY (room_id) REFERENCES rooms(room_id),
   CONSTRAINT chk_reservation_dates CHECK (check_out_date > check_in_date),
   CONSTRAINT chk_number_of_guests CHECK (number_of_guests > 0),
   CONSTRAINT chk_reservation_status CHECK (status IN ('Confirmed', 'CheckedIn', 'CheckedOut', 'Cancelled'))
);

-- 6. payments
CREATE TABLE payments (
   payment_id NUMBER PRIMARY KEY,
   reservation_id NUMBER NOT NULL,
   amount NUMBER(10,2) NOT NULL,
   payment_date TIMESTAMP DEFAULT SYSTIMESTAMP,
   payment_method VARCHAR2(20) NOT NULL,
   status VARCHAR2(20) DEFAULT 'Processed',
   CONSTRAINT fk_payments_reservation FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id),
   CONSTRAINT chk_payment_amount CHECK (amount > 0),
   CONSTRAINT chk_payment_method CHECK (payment_method IN ('Card', 'Cash', 'Transfer')),
   CONSTRAINT chk_payment_status CHECK (status IN ('Processed', 'Pending', 'Refunded'))
);

-- 7. additional services
CREATE TABLE additional_services (
   service_id NUMBER PRIMARY KEY,
   hotel_id NUMBER NOT NULL,
   service_name VARCHAR2(100) NOT NULL,
   price NUMBER(10,2) NOT NULL,
   description VARCHAR2(2000),
   CONSTRAINT fk_services_hotel FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id),
   CONSTRAINT chk_service_price CHECK (price >= 0)
);

-- 8. reservation services
CREATE TABLE reservation_services (
   reservation_service_id NUMBER PRIMARY KEY,
   reservation_id NUMBER NOT NULL,
   service_id NUMBER NOT NULL,
   quantity  NUMBER(2) DEFAULT 1,
   total_price NUMBER(10,2) NOT NULL,
   CONSTRAINT fk_rs_reservation FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id),
   CONSTRAINT fk_rs_service FOREIGN KEY (service_id) REFERENCES additional_services(service_id),
   CONSTRAINT chk_quantity CHECK (quantity > 0),
   CONSTRAINT chk_rs_total_price CHECK (total_price >= 0)
);


-- auto increment TRIGGERS
CREATE OR REPLACE TRIGGER trg_hotels_id
BEFORE INSERT ON hotels
FOR EACH ROW
BEGIN
   IF :NEW.hotel_id IS NULL THEN
      :NEW.hotel_id := seq_hotel.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_room_types_id
BEFORE INSERT ON room_types
FOR EACH ROW
BEGIN
   IF :NEW.room_type_id IS NULL THEN
      :NEW.room_type_id := seq_room_type.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_rooms_id
BEFORE INSERT ON rooms
FOR EACH ROW
BEGIN
   IF :NEW.room_id IS NULL THEN
      :NEW.room_id := seq_room.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_clients_id
BEFORE INSERT ON clients
FOR EACH ROW
BEGIN
   IF :NEW.client_id IS NULL THEN
      :NEW.client_id := seq_client.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_reservations_id
BEFORE INSERT ON reservations
FOR EACH ROW
BEGIN
   IF :NEW.reservation_id IS NULL THEN
      :NEW.reservation_id := seq_reservation.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_payments_id
BEFORE INSERT ON payments
FOR EACH ROW
BEGIN
   IF :NEW.payment_id IS NULL THEN
      :NEW.payment_id := seq_payment.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_services_id
BEFORE INSERT ON additional_services
FOR EACH ROW
BEGIN
   IF :NEW.service_id IS NULL THEN
      :NEW.service_id := seq_service.NEXTVAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_reservation_services_id
BEFORE INSERT ON reservation_services
FOR EACH ROW
BEGIN
   IF :NEW.reservation_service_id IS NULL THEN
      :NEW.reservation_service_id := seq_reservation_service.NEXTVAL;
   END IF;
END;
/

-- business logic trigger
CREATE OR REPLACE TRIGGER trg_calculate_reservation_price
BEFORE INSERT OR UPDATE ON reservations
FOR EACH ROW
DECLARE
   v_price_per_night NUMBER(10,2);
   v_num_nights NUMBER;
BEGIN
   -- Get base price per night from room type
   SELECT rt.base_price_per_night
   INTO v_price_per_night
   FROM rooms r
   INNER JOIN room_types rt ON r.room_type_id = rt.room_type_id
   WHERE r.room_id = :NEW.room_id;
   
   -- Calculate number of nights
   v_num_nights := :NEW.check_out_date - :NEW.check_in_date;
   
   -- Calculate total price
   :NEW.total_price := v_price_per_night * v_num_nights;
END;
/
