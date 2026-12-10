CREATE DATABASE HotelDB;
USE HotelDB;

-- tables

CREATE TABLE RoomType (
    type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    price_per_night DECIMAL(10,2) NOT NULL,
    CHECK (price_per_night > 0)
);


CREATE TABLE Room (
    room_no INT PRIMARY KEY,
    type_id INT NOT NULL,
    floor INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Available',

    FOREIGN KEY (type_id)
        REFERENCES RoomType(type_id),

    CHECK (floor > 0),
    CHECK (status IN ('Available', 'Maintenance'))
);


CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE
);


CREATE TABLE Reservation (
    res_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    room_no INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Confirmed',

    FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id),

    FOREIGN KEY (room_no)
        REFERENCES Room(room_no),

    CHECK (check_out > check_in),

    CHECK (status IN ('Confirmed', 'CheckedIn',
                      'Completed', 'Cancelled'))
);


-- ============================================
-- SAMPLE DATA INSERTION
-- ============================================

INSERT INTO RoomType (type_name, price_per_night)
VALUES
('Standard', 1500),
('Deluxe', 2500),
('Suite', 5000);


INSERT INTO Room VALUES
(101, 1, 1, 'Available'),
(102, 1, 1, 'Available'),
(103, 1, 1, 'Available'),
(201, 2, 2, 'Available'),
(202, 2, 2, 'Available'),
(203, 2, 2, 'Maintenance'),
(301, 3, 3, 'Available'),
(302, 3, 3, 'Available');


INSERT INTO Customer (name, phone, email)
VALUES
('Rahul', '9876543210', 'rahul@gmail.com'),
('Amit', '9876543211', 'amit@gmail.com'),
('Priya', '9876543212', 'priya@gmail.com'),
('Sneha', '9876543213', 'sneha@gmail.com'),
('Rohan', '9876543214', 'rohan@gmail.com');


INSERT INTO Reservation
(customer_id, room_no, check_in, check_out, status)
VALUES
(1, 101, '2026-12-01', '2026-12-04', 'Completed'),
(1, 201, '2026-12-05', '2026-12-08', 'Completed'),
(2, 102, '2026-12-02', '2026-12-05', 'Completed'),
(3, 301, '2026-12-10', '2026-12-15', 'Confirmed'),
(4, 202, '2026-12-12', '2026-12-14', 'Confirmed'),
(2, 101, '2026-11-10', '2026-11-12', 'Completed'),
(5, 201, '2026-12-20', '2026-12-22', 'Confirmed');


-- ============================================
-- DISPLAY TABLE DATA
-- ============================================

SELECT * FROM RoomType;
SELECT * FROM Room;
SELECT * FROM Customer;
SELECT * FROM Reservation;


-- ============================================
-- SQL QUERIES
-- ============================================


-- QUERY 1: List Available Rooms of a Given Type

SELECT r.room_no, rt.type_name, rt.price_per_night
FROM Room r
JOIN RoomType rt
ON r.type_id = rt.type_id
WHERE rt.type_name = 'Deluxe'
AND r.status = 'Available'
ORDER BY r.room_no ASC;


-- QUERY 2: Generate Bills for Each Reservation

SELECT
    r.res_id,
    c.name AS customer_name,
    r.room_no,
    rt.type_name,
    DATEDIFF(r.check_out, r.check_in) AS total_nights,
    rt.price_per_night,
    DATEDIFF(r.check_out, r.check_in)
        * rt.price_per_night AS total_bill

FROM Reservation r

JOIN Customer c
ON r.customer_id = c.customer_id

JOIN Room rm
ON r.room_no = rm.room_no

JOIN RoomType rt
ON rm.type_id = rt.type_id;


-- QUERY 3: Count Reservations per Room Type using GROUP BY

SELECT
    rt.type_name,
    COUNT(r.res_id) AS total_reservations

FROM Reservation r

JOIN Room rm
ON r.room_no = rm.room_no

JOIN RoomType rt
ON rm.type_id = rt.type_id

GROUP BY rt.type_name;


-- QUERY 4: Find Customers with More Than One Reservation using HAVING

SELECT
    c.customer_id,
    c.name,
    COUNT(r.res_id) AS total_reservations

FROM Customer c

JOIN Reservation r
ON c.customer_id = r.customer_id

GROUP BY c.customer_id, c.name

HAVING COUNT(r.res_id) > 1;


-- QUERY 5: Display Reservation Details using Multiple JOINs

SELECT
    r.res_id,
    c.name AS customer_name,
    c.phone,
    rm.room_no,
    rt.type_name,
    r.check_in,
    r.check_out,
    r.status

FROM Reservation r

JOIN Customer c
ON r.customer_id = c.customer_id

JOIN Room rm
ON r.room_no = rm.room_no

JOIN RoomType rt
ON rm.type_id = rt.type_id

ORDER BY r.res_id;


-- QUERY 6: Find Rooms That Have Never Been Booked using LEFT JOIN

SELECT
    rm.room_no,
    rt.type_name,
    rm.floor,
    rm.status

FROM Room rm

JOIN RoomType rt
ON rm.type_id = rt.type_id

LEFT JOIN Reservation r
ON rm.room_no = r.room_no

WHERE r.res_id IS NULL

ORDER BY rm.room_no;


-- QUERY 7: Find the Customer with the Highest Total Bill using Subquery

SELECT
    c.customer_id,
    c.name,
    SUM(
        DATEDIFF(r.check_out, r.check_in)
        * rt.price_per_night
    ) AS total_bill

FROM Customer c

JOIN Reservation r
ON c.customer_id = r.customer_id

JOIN Room rm
ON r.room_no = rm.room_no

JOIN RoomType rt
ON rm.type_id = rt.type_id

GROUP BY c.customer_id, c.name

HAVING SUM(
    DATEDIFF(r.check_out, r.check_in)
    * rt.price_per_night
) = (

    SELECT MAX(customer_bill)
    FROM (
        SELECT
            SUM(
                DATEDIFF(r2.check_out, r2.check_in)
                * rt2.price_per_night
            ) AS customer_bill

        FROM Reservation r2

        JOIN Room rm2
        ON r2.room_no = rm2.room_no

        JOIN RoomType rt2
        ON rm2.type_id = rt2.type_id

        GROUP BY r2.customer_id
    ) AS bill_summary
);


-- QUERY 8: Retrieve Reservations for the Current Month

SELECT
    res_id,
    customer_id,
    room_no,
    check_in,
    check_out,
    status

FROM Reservation

WHERE MONTH(check_in) = MONTH(CURDATE())
AND YEAR(check_in) = YEAR(CURDATE());


-- QUERY 9: Find Rooms Whose Price Is Above the Average Price

SELECT
    r.room_no,
    rt.type_name,
    rt.price_per_night

FROM Room r

JOIN RoomType rt
ON r.type_id = rt.type_id

WHERE rt.price_per_night > (
    SELECT AVG(price_per_night)
    FROM RoomType
)

ORDER BY rt.price_per_night DESC;


-- QUERY 10: Create Customer Billing View (vw_customer_bill)

CREATE VIEW vw_customer_bill AS

SELECT
    r.res_id,
    c.customer_id,
    c.name AS customer_name,
    r.room_no,
    rt.type_name,
    r.check_in,
    r.check_out,

    DATEDIFF(r.check_out, r.check_in) AS total_nights,

    rt.price_per_night,

    DATEDIFF(r.check_out, r.check_in)
        * rt.price_per_night AS total_bill

FROM Reservation r
JOIN Customer c
ON r.customer_id = c.customer_id
JOIN Room rm
ON r.room_no = rm.room_no
JOIN RoomType rt
ON rm.type_id = rt.type_id;


-- DISPLAY CUSTOMER BILLING VIEW

SELECT * FROM vw_customer_bill;


-- GENERATE TOTAL REVENUE REPORT

SELECT SUM(total_bill) AS total_revenue
FROM vw_customer_bill;


-- ============================================
-- BONUS QUERY
-- ============================================


-- QUERY 11: Find Rooms Available Between Two Given Dates

SET @new_checkin = '2026-12-11';
SET @new_checkout = '2026-12-14';

SELECT
    rm.room_no,
    rt.type_name,
    rt.price_per_night,
    rm.floor

FROM Room rm

JOIN RoomType rt
ON rm.type_id = rt.type_id

LEFT JOIN Reservation r
ON rm.room_no = r.room_no
AND r.status != 'Cancelled'
AND r.check_in < @new_checkout
AND r.check_out > @new_checkin

WHERE r.res_id IS NULL
AND rm.status = 'Available'

ORDER BY rm.room_no;
```