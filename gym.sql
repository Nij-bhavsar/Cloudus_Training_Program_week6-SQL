CREATE DATABASE gym_db;
USE gym_db;

-- Table 1: members
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(15),
    join_date DATE NOT NULL
);

-- Table 2: trainers
CREATE TABLE trainers (
    trainer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    CHECK (status IN ('ACTIVE', 'LEFT'))
);

-- Table 3: memberships
CREATE TABLE memberships (
    membership_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    monthly_fee DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',

    FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    CHECK (monthly_fee > 0),
    CHECK (status IN ('ACTIVE', 'PAUSED', 'EXPIRED')),
    CHECK (end_date IS NULL OR end_date >= start_date)
);

-- Table 4: classes
CREATE TABLE classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(100) NOT NULL,
    trainer_id INT,
    class_time DATETIME NOT NULL,
    max_capacity INT NOT NULL,
    status VARCHAR(20) DEFAULT 'SCHEDULED',

    FOREIGN KEY (trainer_id)
        REFERENCES trainers(trainer_id)
        ON DELETE SET NULL,

    CHECK (max_capacity > 0),
    CHECK (status IN ('SCHEDULED', 'CANCELLED', 'COMPLETED'))
);

-- Table 5: bookings
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    class_id INT NOT NULL,
    booking_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'BOOKED',

    FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    FOREIGN KEY (class_id)
        REFERENCES classes(class_id),

    UNIQUE (member_id, class_id),

    CHECK (status IN ('BOOKED', 'ATTENDED', 'CANCELLED', 'NO_SHOW'))
);

-- Table 6: payments
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    membership_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'PAID',

    FOREIGN KEY (membership_id)
        REFERENCES memberships(membership_id),

    CHECK (amount > 0),
    CHECK (period_end >= period_start),
    CHECK (payment_status IN ('PAID', 'PENDING', 'FAILED')),

    UNIQUE (membership_id, period_start)
);

-- Sample data

-- Members
INSERT INTO members (name, email, phone, join_date)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', '2026-01-01'),
('Amit', 'amit@gmail.com', '9876543211', '2026-02-01'),
('Priya', 'priya@gmail.com', '9876543212', '2026-03-01'),
('Neha', 'neha@gmail.com', '9876543213', '2026-04-01'),
('Karan', 'karan@gmail.com', '9876543214', '2026-05-01');

-- Trainers
INSERT INTO trainers (name, specialization, phone)
VALUES
('John', 'Yoga', '9876500001'),
('David', 'Strength Training', '9876500002'),
('Sarah', 'Zumba', '9876500003');

-- Memberships
INSERT INTO memberships
(member_id, start_date, end_date, monthly_fee, status)
VALUES
(1, '2026-11-01', NULL, 1000, 'ACTIVE'),
(2, '2026-11-01', NULL, 1000, 'ACTIVE'),
(3, '2026-11-01', NULL, 1200, 'ACTIVE'),
(4, '2026-11-01', NULL, 1000, 'ACTIVE'),
(5, '2026-11-01', NULL, 1000, 'PAUSED');

-- Classes
INSERT INTO classes
(class_name, trainer_id, class_time, max_capacity, status)
VALUES
('Yoga', 1, '2026-12-02 07:00:00', 20, 'COMPLETED'),
('Yoga', 1, '2026-12-04 07:00:00', 20, 'COMPLETED'),
('Strength Training', 2, '2026-12-03 08:00:00', 15, 'COMPLETED'),
('Zumba', 3, '2026-12-05 09:00:00', 25, 'COMPLETED'),
('Yoga', 1, '2026-12-10 07:00:00', 20, 'SCHEDULED');

-- Bookings
INSERT INTO bookings
(member_id, class_id, booking_date, status)
VALUES
(1, 1, '2026-12-01 10:00:00', 'ATTENDED'),
(2, 1, '2026-12-01 11:00:00', 'ATTENDED'),
(3, 1, '2026-12-01 12:00:00', 'ATTENDED'),
(1, 2, '2026-12-03 10:00:00', 'ATTENDED'),
(2, 2, '2026-12-03 11:00:00', 'ATTENDED'),
(3, 3, '2026-12-02 10:00:00', 'ATTENDED'),
(4, 3, '2026-12-02 11:00:00', 'ATTENDED'),
(1, 4, '2026-12-04 10:00:00', 'ATTENDED'),
(4, 4, '2026-12-04 11:00:00', 'ATTENDED'),
(5, 1, '2026-12-01 13:00:00', 'CANCELLED');

-- Payments
INSERT INTO payments
(membership_id, amount, payment_date,
 period_start, period_end, payment_status)
VALUES
(1, 1000, '2026-11-01', '2026-11-01', '2026-11-30', 'PAID'),
(2, 1000, '2026-11-01', '2026-11-01', '2026-11-30', 'PAID'),
(3, 1200, '2026-11-01', '2026-11-01', '2026-11-30', 'PAID'),
(4, 1000, '2026-11-01', '2026-11-01', '2026-11-30', 'PAID'),
(1, 1000, '2026-12-01', '2026-12-01', '2026-12-31', 'PAID'),
(2, 1000, '2026-12-01', '2026-12-01', '2026-12-31', 'PAID'),
(3, 1200, '2026-12-01', '2026-12-01', '2026-12-31', 'PAID'),
(4, 1000, '2026-12-01', '2026-12-01', '2026-12-31', 'PAID');

SELECT * FROM members;
SELECT * FROM trainers;
SELECT * FROM memberships;
SELECT * FROM bookings;
SELECT * FROM payments;
SELECT * FROM classes;

INSERT INTO members (name, email, phone, join_date)
VALUES ('New member', 'new@gmail.com', '9876543215', '2026-12-01');

INSERT INTO memberships
(member_id, start_date, monthly_fee, status)
VALUES
(6, '2026-12-01', 1000, 'ACTIVE');

-- inserting data for query 2
INSERT INTO members (name, email, phone, join_date)
VALUES ('Nij', 'nij@gmail.com', '9376543215', '2026-12-01');

INSERT INTO memberships
(member_id, start_date, monthly_fee, status)
VALUES
(7, '2026-12-01', 1000, 'ACTIVE');

-- QUERY 1: to find most popular classes.
SELECT c.class_name, COUNT(booking_id) AS total_attendance FROM classes c
JOIN bookings b 
ON c.class_id = b.class_id 
WHERE b.status = 'ATTENDED' 
GROUP BY c.class_name 
ORDER BY total_attendance DESC;

-- QUERY 2: Members who have not attended in the last 30 days.
SELECT m.name, m.email, m.phone, b.status AS attendence
FROM members m
JOIN memberships s
    ON m.member_id = s.member_id
LEFT JOIN bookings b
    ON m.member_id = b.member_id
    AND b.status = 'ATTENDED'
LEFT JOIN classes c
    ON b.class_id = c.class_id
    AND c.class_time >= NOW() - INTERVAL 30 DAY
    AND c.class_time <= NOW()
WHERE s.status = 'ACTIVE'
AND c.class_id IS NULL;

-- Query 3: revenue per trainer.

SELECT * FROM trainers;
SELECT * FROM memberships;
SELECT * FROM members;
SELECT DISTINCT class_name FROM classes;

-- QUERY 3: Revenue per trainer

SELECT t.name AS trainer,
    ROUND(SUM(me.monthly_fee / x.total_classes), 2) AS total_revenue
FROM memberships me
JOIN bookings b ON me.member_id = b.member_id
JOIN classes c ON b.class_id = c.class_id
JOIN trainers t ON c.trainer_id = t.trainer_id
JOIN (
    SELECT member_id, COUNT(*) AS total_classes
    FROM bookings
    WHERE status = 'ATTENDED'
    GROUP BY member_id
) x ON me.member_id = x.member_id
WHERE b.status = 'ATTENDED'
GROUP BY t.trainer_id, t.name;

-- 5. One paragraph on a design decision you made and why
/* I have made this design of 6 tables which are members, trainers, payments, classes, bookings, memberships. 
all are connected with each other because these are the required tables, we can manage easily the gym members data.
members table stores the member's personal data, trainers table stores the trainer's personal data, payments table stores the payment paid by all members,
classes table stores the information about the classes, bookings table stores the data for newly joind members according to their classes, 
memberships table stores the data in which the member is active or not. */