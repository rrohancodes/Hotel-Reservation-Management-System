# Hotel Reservation Management System

A SQL-based Hotel Reservation Management System developed using **MySQL** to manage hotel rooms, customers, reservations, billing and room availability.

## Project Overview

Traditional paper-based hotel booking systems are prone to errors such as double bookings, incorrect billing and inefficient reservation management.

This project aims to solve these problems by designing a relational database using MySQL that maintains customer records, room information and reservation details while generating bills and providing room availability reports.

## Objectives

- Maintain room categories, room details and pricing.
- Store customer information.
- Manage hotel reservations.
- Generate bills automatically based on the number of nights stayed.
- Identify rooms that are available for specific dates.
- Generate reservation and billing reports.
- Reduce manual errors in reservation management.

## Technologies Used

- **Database:** MySQL
- **IDE:** MySQL Workbench
- **Language:** SQL

## Database Schema

The database consists of four main tables:

| Table | Description |
|---|---|
| RoomType | Stores room categories and prices per night. |
| Room | Stores room numbers, floor details and room status. |
| Customer | Stores customer names, phone numbers and email addresses. |
| Reservation | Stores booking details, check-in/check-out dates and reservation status. |

### Table Relationships

- One RoomType can have multiple Rooms.
- One Customer can have multiple Reservations.
- One Room can have multiple Reservations over different dates.
- Each Reservation belongs to one Customer and one Room.

## Features Implemented

### 1. Room Management
- Display available rooms of a particular category.
- Retrieve rooms that have never been booked.
- Find rooms whose prices are above the average room price.

### 2. Reservation Management
- Store customer reservation details.
- Display complete reservation information using JOIN operations.
- Find reservations made during the current month.
- Identify rooms available between two given dates.

### 3. Billing Management
- Calculate the number of nights using `DATEDIFF()`.
- Generate bills using room prices and reservation duration.
- Identify customers with the highest total bill.
- Calculate total revenue.
- Create a reusable billing VIEW.

## SQL Concepts Implemented

The project demonstrates the following SQL concepts:

- CREATE DATABASE and CREATE TABLE
- Primary Keys and Foreign Keys
- AUTO_INCREMENT
- NOT NULL and UNIQUE constraints
- CHECK constraints
- INSERT and SELECT statements
- WHERE and ORDER BY
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate Functions: COUNT(), SUM(), AVG(), MAX()
- Subqueries
- Date Functions: DATEDIFF(), CURDATE(), MONTH(), YEAR()
- CREATE VIEW
- NULL handling using IS NULL

## Project Queries

The project implements the following 10 SQL queries:

| No. | Query Description | SQL Concept |
|---|---|---|
| 1 | List available rooms of a given type. | WHERE, JOIN, ORDER BY |
| 2 | Generate bills for reservations. | DATEDIFF(), JOIN |
| 3 | Count reservations per room type. | GROUP BY, COUNT() |
| 4 | Find customers with more than one reservation. | GROUP BY, HAVING |
| 5 | Display complete reservation details. | Multiple JOINs |
| 6 | Find rooms that have never been booked. | LEFT JOIN, IS NULL |
| 7 | Find the customer with the highest total bill. | Subquery, MAX(), SUM() |
| 8 | Retrieve reservations for the current month. | Date Functions |
| 9 | Find rooms with prices above the average. | Subquery, AVG() |
| 10 | Create a customer billing view. | CREATE VIEW |

### Bonus Feature: Date-Based Room Availability

The system identifies rooms available between two specified dates using date-overlap conditions.

It:
- Excludes rooms with overlapping reservations.
- Excludes rooms under maintenance.
- Ignores cancelled reservations.
- Allows consecutive bookings without date conflicts.

## Billing Calculation

The billing system calculates the total amount using:

**Total Bill = Number of Nights × Price Per Night**

The number of nights is calculated using MySQL's `DATEDIFF()` function.

A VIEW named `vw_customer_bill` is created to provide reusable customer billing information.

## Project Structure

```text
Hotel-Reservation-Management-System/
│
├── Hotel_Reservation_System.sql
│
├── README.md
│
├── Screenshots/
│   ├── Database_Schema.png
│   ├── RoomType.png
│   ├── Customer.png
│   ├── Room.png
│   └── Reservation.png
│
└── Query/
    ├── Query_1.png
    ├── Query_2.png
    ├── Query_3.png
    ├── Query_4.png
    ├── Query_5.png
    ├── Query_6.png
    ├── Query_7.png
    ├── Query_8.png
    ├── Query_9.png
    ├── Query_10.png
    ├── Customer_Billing_Report.png
    └── Bonus_Room_Availability.png
```

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Clone or download this repository.
3. Open MySQL Workbench.
4. Open `Hotel_Reservation_System.sql`.
5. Execute the SQL script.
6. The database `HotelDB` and its tables will be created.
7. Execute individual queries to explore the system and generate reports.

**Note:** The SQL script creates the database and inserts sample records. If you have already created the database, use a fresh database or remove existing objects before running the complete script again.

## Expected Outcome

The project provides a structured relational database for hotel reservation management, enabling efficient room management, customer record maintenance, reservation tracking, automated billing calculations and date-based room availability checking.

---

**Project Type:** DBMS Mini Project  
**Database:** MySQL  
**Domain:** Hotel Management System
