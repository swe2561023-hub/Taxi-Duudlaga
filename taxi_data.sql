-- Taxi-Duudlaga: sample data
USE taxi_duudlaga;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO passenger (last_name, first_name, phone, email) VALUES
('Bat',   'Bold',     '99110001', 'bold@mail.mn'),
('Dorj',  'Sarnai',   '99110002', 'sarnai@mail.mn'),
('Enkh',  'Temuulen', '99110003', NULL),
('Naran', 'Tuya',     '99110004', 'tuya@mail.mn');

INSERT INTO vehicle (plate_no, model, color, seats) VALUES
('1234УБА', 'Toyota Prius',    'White',  5),
('5678УНБ', 'Hyundai Elantra', 'Black',  5),
('9012УБГ', 'Toyota Camry',    'Silver', 5),
('3456УНД', 'Kia Ceed',        'Blue',   5);

INSERT INTO driver (last_name, first_name, phone, license_no, rating, status, plate_no) VALUES
('Ganbat', 'Munkh',  '88110001', 'MN-10001', 4.8, 'online',  '1234УБА'),
('Tsend',  'Oyun',   '88110002', 'MN-10002', 4.5, 'busy',    '5678УНБ'),
('Lkham',  'Erdene', '88110003', 'MN-10003', 4.9, 'online',  '9012УБГ'),
('Sukh',   'Bayar',  '88110004', 'MN-10004', 4.2, 'offline', '3456УНД');

INSERT INTO trip (passenger_id, driver_id, pickup_address, dropoff_address, status, distance_km, fare_amount) VALUES
(1, 1,    'Sukhbaatar Square', 'Zaisan',           'completed', 6.50,  9800),
(2, 2,    'Narantuul Market',  'Chinggis Airport', 'completed', 48.00, 65000),
(3, 3,    'MULS campus',       'State Dept Store', 'ongoing',   NULL,  NULL),
(4, NULL, 'Bayanzurkh',        'Misheel Expo',     'requested', NULL,  NULL);

INSERT INTO payment (trip_id, amount, method) VALUES
(1, 9800,  'qpay'),
(2, 65000, 'card');

SELECT * FROM passenger;
SELECT * FROM vehicle;
SELECT * FROM driver;
SELECT * FROM trip;
SELECT * FROM payment;
