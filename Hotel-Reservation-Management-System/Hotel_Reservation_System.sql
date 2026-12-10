create DATABASE HotelDB;
use HotelDB;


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



SELECT * FROM RoomType;
SELECT * FROM Room;
SELECT * FROM Customer;
SELECT * FROM Reservation;

