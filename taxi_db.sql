-- Taxi-Duudlaga: schema (MySQL 8, InnoDB)
SET FOREIGN_KEY_CHECKS = 0;
DROP DATABASE IF EXISTS taxi_duudlaga;
SET FOREIGN_KEY_CHECKS = 1;

CREATE DATABASE taxi_duudlaga
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE taxi_duudlaga;

CREATE TABLE passenger (
    passenger_id INT AUTO_INCREMENT,
    last_name    VARCHAR(50)  NOT NULL,
    first_name   VARCHAR(50)  NOT NULL,
    phone        VARCHAR(15)  NOT NULL,
    email        VARCHAR(100) NULL,
    created_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_passenger PRIMARY KEY (passenger_id),
    CONSTRAINT uq_passenger_phone UNIQUE (phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE vehicle (
    plate_no VARCHAR(10) NOT NULL,
    model    VARCHAR(50) NOT NULL,
    color    VARCHAR(30) NOT NULL,
    seats    INT         NOT NULL,
    CONSTRAINT pk_vehicle PRIMARY KEY (plate_no),
    CONSTRAINT ck_vehicle_seats CHECK (seats BETWEEN 2 AND 8)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE driver (
    driver_id  INT AUTO_INCREMENT,
    last_name  VARCHAR(50)  NOT NULL,
    first_name VARCHAR(50)  NOT NULL,
    phone      VARCHAR(15)  NOT NULL,
    license_no VARCHAR(20)  NOT NULL,
    rating     DECIMAL(2,1) NOT NULL DEFAULT 5.0,
    status     VARCHAR(10)  NOT NULL DEFAULT 'offline',
    plate_no   VARCHAR(10)  NOT NULL,
    CONSTRAINT pk_driver PRIMARY KEY (driver_id),
    CONSTRAINT uq_driver_phone UNIQUE (phone),
    CONSTRAINT uq_driver_license UNIQUE (license_no),
    CONSTRAINT uq_driver_plate UNIQUE (plate_no),
    CONSTRAINT ck_driver_rating CHECK (rating BETWEEN 0 AND 5),
    CONSTRAINT ck_driver_status CHECK (status IN ('online','busy','offline')),
    CONSTRAINT fk_driver_vehicle FOREIGN KEY (plate_no)
        REFERENCES vehicle (plate_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE trip (
    trip_id         INT AUTO_INCREMENT,
    passenger_id    INT          NOT NULL,
    driver_id       INT          NULL,
    pickup_address  VARCHAR(150) NOT NULL,
    dropoff_address VARCHAR(150) NOT NULL,
    requested_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status          VARCHAR(12)  NOT NULL DEFAULT 'requested',
    distance_km     DECIMAL(6,2) NULL,
    fare_amount     DECIMAL(10,2) NULL,
    CONSTRAINT pk_trip PRIMARY KEY (trip_id),
    CONSTRAINT ck_trip_status CHECK (status IN
        ('requested','accepted','ongoing','completed','cancelled')),
    CONSTRAINT ck_trip_distance CHECK (distance_km > 0),
    CONSTRAINT ck_trip_fare CHECK (fare_amount >= 0),
    CONSTRAINT fk_trip_passenger FOREIGN KEY (passenger_id)
        REFERENCES passenger (passenger_id),
    CONSTRAINT fk_trip_driver FOREIGN KEY (driver_id)
        REFERENCES driver (driver_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT,
    trip_id    INT           NOT NULL,
    amount     DECIMAL(10,2) NOT NULL,
    method     VARCHAR(10)   NOT NULL,
    paid_at    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_payment PRIMARY KEY (payment_id),
    CONSTRAINT uq_payment_trip UNIQUE (trip_id),
    CONSTRAINT ck_payment_amount CHECK (amount > 0),
    CONSTRAINT ck_payment_method CHECK (method IN ('cash','card','qpay')),
    CONSTRAINT fk_payment_trip FOREIGN KEY (trip_id)
        REFERENCES trip (trip_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
