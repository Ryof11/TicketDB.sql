-- =========================================
-- Movie Ticket Booking System Database
-- =========================================


-- =========================================
-- CREATE DATABASE
-- =========================================

CREATE DATABASE IF NOT EXISTS MovieTicketDB;

USE MovieTicketDB;


-- =========================================
-- DROP TABLES
-- =========================================

DROP TABLE IF EXISTS PAYMENT;
DROP TABLE IF EXISTS BOOKING;
DROP TABLE IF EXISTS SHOWTIME;
DROP TABLE IF EXISTS CUSTOMER_PHONE;
DROP TABLE IF EXISTS MOVIE_GENRE;
DROP TABLE IF EXISTS MOVIE_LANGUAGE;
DROP TABLE IF EXISTS CUSTOMER;
DROP TABLE IF EXISTS MOVIE;
DROP TABLE IF EXISTS CINEMA_HALL;


-- =========================================
-- CREATE TABLES
-- =========================================

-- CUSTOMER TABLE
CREATE TABLE CUSTOMER (
  CustomerID INT PRIMARY KEY,
  FName VARCHAR(50),
  LName VARCHAR(50),
  Email VARCHAR(100),
  PasswordHash VARCHAR(255),
  RegisteredAt DATE
);

-- CUSTOMER PHONE TABLE
CREATE TABLE CUSTOMER_PHONE (
  CustomerID INT,
  Phone VARCHAR(20),
  PRIMARY KEY (CustomerID, Phone),
  FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID)
);

-- MOVIE TABLE
CREATE TABLE MOVIE (
  MovieID INT PRIMARY KEY,
  Title VARCHAR(100),
  Description TEXT,
  DurationMins INT,
  AgeRating VARCHAR(10)
);

-- MOVIE GENRE TABLE
CREATE TABLE MOVIE_GENRE (
  MovieID INT,
  Genre VARCHAR(50),
  PRIMARY KEY (MovieID, Genre),
  FOREIGN KEY (MovieID) REFERENCES MOVIE(MovieID)
);

-- MOVIE LANGUAGE TABLE
CREATE TABLE MOVIE_LANGUAGE (
  MovieID INT,
  Language VARCHAR(50),
  PRIMARY KEY (MovieID, Language),
  FOREIGN KEY (MovieID) REFERENCES MOVIE(MovieID)
);

-- CINEMA HALL TABLE
CREATE TABLE CINEMA_HALL (
  HallID INT PRIMARY KEY,
  HallName VARCHAR(50),
  HallType VARCHAR(50),
  TotalSeats INT
);

-- SHOWTIME TABLE
CREATE TABLE SHOWTIME (
  ShowtimeID INT PRIMARY KEY,
  MovieID INT,
  HallID INT,
  ShowDate DATE,
  StartTime TIME,
  EndTime TIME,
  TicketPrice DECIMAL(10,2),
  FOREIGN KEY (MovieID) REFERENCES MOVIE(MovieID),
  FOREIGN KEY (HallID) REFERENCES CINEMA_HALL(HallID)
);

-- BOOKING TABLE
CREATE TABLE BOOKING (
  BookingID INT PRIMARY KEY,
  CustomerID INT,
  ShowtimeID INT,
  BookingDate DATE,
  NumberOfSeats INT,
  Status VARCHAR(20),
  FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
  FOREIGN KEY (ShowtimeID) REFERENCES SHOWTIME(ShowtimeID)
);

-- PAYMENT TABLE
CREATE TABLE PAYMENT (
  PaymentID INT PRIMARY KEY,
  BookingID INT,
  PaymentMethod VARCHAR(50),
  PaymentDate DATE,
  AmountPaid DECIMAL(10,2),
  PaymentStatus VARCHAR(20),
  TransactionID VARCHAR(100),
  FOREIGN KEY (BookingID) REFERENCES BOOKING(BookingID)
);


-- =========================================
-- INSERT SAMPLE DATA
-- =========================================

-- INSERT INTO CUSTOMER
INSERT INTO CUSTOMER
(CustomerID, FName, LName, Email, PasswordHash, RegisteredAt)
VALUES
(1, 'Sura', 'Ali', 'sara@gmail.com', 'pass123', '2026-01-10'),
(2, 'Ryof', 'Ahmed', 'noor@gmail.com', 'pass456', '2026-01-11'),
(3, 'Ghadi', 'Khalid', 'Ghadi@gmail.com', 'pass789', '2026-01-12'),
(4, 'Jana', 'Saad', 'raghad@gmail.com', 'pass111', '2026-01-13'),
(5, 'Haya', 'Omar', 'haya@gmail.com', 'pass222', '2026-01-14'),
(6, 'Dana', 'Salem', 'pass333', 'pass333', '2026-01-15'),
(7, 'Nora', 'Fahad', 'nora@gmail.com', 'pass444', '2026-01-16');

-- INSERT INTO CUSTOMER_PHONE
INSERT INTO CUSTOMER_PHONE
(CustomerID, Phone)
VALUES
(1, '0501111111'),
(2, '0502222222'),
(3, '0503333333'),
(4, '0504444444'),
(5, '0505555555'),
(6, '0506666666'),
(7, '0507777777');

-- INSERT INTO MOVIE
INSERT INTO MOVIE
(MovieID, Title, Description, DurationMins, AgeRating)
VALUES
(1, 'Inception', 'Science fiction movie', 148, 'PG-13'),
(2, 'Frozen', 'Animated Disney movie', 102, 'G'),
(3, 'Avengers Endgame', 'Marvel superhero movie', 181, 'PG-13'),
(4, 'Interstellar', 'Space adventure movie', 169, 'PG-13'),
(5, 'The Batman', 'Action crime movie', 176, 'PG-13'),
(6, 'Coco', 'Animated family movie', 105, 'G'),
(7, 'Joker', 'Psychological drama movie', 122, 'R');

-- INSERT INTO MOVIE_GENRE
INSERT INTO MOVIE_GENRE
(MovieID, Genre)
VALUES
(1, 'Sci-Fi'),
(2, 'Animation'),
(3, 'Action'),
(4, 'Adventure'),
(5, 'Crime'),
(6, 'Family'),
(7, 'Drama');

-- INSERT INTO MOVIE_LANGUAGE
INSERT INTO MOVIE_LANGUAGE
(MovieID, Language)
VALUES
(1, 'Arabic'),
(2, 'English'),
(3, 'Turkish'),
(4, 'Spanish'),
(5, 'English'),
(6, 'Spanish'),
(7, 'English');

-- INSERT INTO CINEMA_HALL
INSERT INTO CINEMA_HALL
(HallID, HallName, HallType, TotalSeats)
VALUES
(1, 'Hall A', 'IMAX', 150),
(2, 'Hall B', 'VIP', 80),
(3, 'Hall C', 'Standard', 120),
(4, 'Hall D', '3D', 100),
(5, 'Hall E', 'Standard', 110),
(6, 'Hall F', 'VIP', 90),
(7, 'Hall G', 'IMAX', 160);

-- INSERT INTO SHOWTIME
INSERT INTO SHOWTIME
(ShowtimeID, MovieID, HallID, ShowDate, StartTime, EndTime, TicketPrice)
VALUES
(1, 1, 1, '2026-05-10', '18:00:00', '20:30:00', 55.00),
(2, 2, 2, '2026-05-10', '16:00:00', '17:45:00', 40.00),
(3, 3, 3, '2026-05-11', '19:00:00', '22:00:00', 60.00),
(4, 4, 4, '2026-05-11', '20:00:00', '22:50:00', 58.00),
(5, 5, 5, '2026-05-12', '17:00:00', '20:00:00', 50.00),
(6, 6, 6, '2026-05-12', '15:00:00', '16:50:00', 35.00),
(7, 7, 7, '2026-05-13', '21:00:00', '23:10:00', 65.00);

-- INSERT INTO BOOKING
INSERT INTO BOOKING
(BookingID, CustomerID, ShowtimeID, BookingDate, NumberOfSeats, Status)
VALUES
(1, 1, 1, '2026-05-01', 2, 'Confirmed'),
(2, 2, 2, '2026-05-01', 4, 'Pending'),
(3, 3, 3, '2026-05-02', 1, 'Confirmed'),
(4, 4, 4, '2026-05-02', 3, 'Cancelled'),
(5, 5, 5, '2026-05-03', 2, 'Confirmed'),
(6, 6, 6, '2026-05-03', 5, 'Pending'),
(7, 7, 7, '2026-05-04', 1, 'Confirmed');

-- INSERT INTO PAYMENT
INSERT INTO PAYMENT
(PaymentID, BookingID, PaymentMethod, PaymentDate, AmountPaid, PaymentStatus, TransactionID)
VALUES
(1, 1, 'Credit Card', '2026-05-01', 110.00, 'Paid', 'TXN1001'),
(2, 2, 'Apple Pay', '2026-05-01', 160.00, 'Pending', 'TXN1002'),
(3, 3, 'Cash', '2026-05-02', 60.00, 'Paid', 'TXN1003'),
(4, 4, 'Credit Card', '2026-05-02', 174.00, 'Refunded', 'TXN1004'),
(5, 5, 'Mada', '2026-05-03', 100.00, 'Paid', 'TXN1005'),
(6, 6, 'Apple Pay', '2026-05-03', 175.00, 'Pending', 'TXN1006'),
(7, 7, 'Cash', '2026-05-04', 65.00, 'Paid', 'TXN1007');


-- =========================================
-- ALTER TABLE
-- =========================================

ALTER TABLE CUSTOMER
ADD MembershipType VARCHAR(20);

-- =========================================
-- CRUD OPERATIONS & COMPLEX QUERIES
-- =========================================


-- =========================================
-- DELETE QUERY 1
-- Delete movie language for MovieID = 7
-- =========================================

SELECT * 
FROM MOVIE_LANGUAGE
WHERE MovieID = 7;

DELETE FROM MOVIE_LANGUAGE
WHERE MovieID = 7 
AND Language = 'English';

SELECT * 
FROM MOVIE_LANGUAGE
WHERE MovieID = 7;


-- =========================================
-- UPDATE QUERY 1
-- Update customer email
-- =========================================

SELECT * 
FROM CUSTOMER
WHERE CustomerID = 1;

UPDATE CUSTOMER
SET Email = 'sura_updated_email@gmail.com'
WHERE CustomerID = 1;

SELECT * 
FROM CUSTOMER
WHERE CustomerID = 1;


-- =========================================
-- UPDATE QUERY 2
-- Update booking status
-- =========================================

SELECT *
FROM BOOKING
WHERE BookingID = 2;

UPDATE BOOKING
SET Status = 'Confirmed'
WHERE BookingID = 2;

SELECT *
FROM BOOKING
WHERE BookingID = 2;


-- =========================================
-- DELETE QUERY 2
-- Delete movie genre
-- =========================================

SELECT * 
FROM MOVIE_GENRE
WHERE MovieID = 3;

DELETE FROM MOVIE_GENRE
WHERE MovieID = 3 
AND Genre = 'Action';


-- =========================================
-- DELETE QUERY 3
-- Delete movie language for MovieID = 6
-- =========================================

SELECT * 
FROM MOVIE_LANGUAGE
WHERE MovieID = 6;

DELETE FROM MOVIE_LANGUAGE
WHERE MovieID = 6 
AND Language = 'Spanish';


-- =========================================
-- SELECT QUERY 1
-- Display customer bookings using JOIN
-- =========================================

SELECT 
  c.FName, 
  c.LName,
  b.BookingID,
  b.Status
FROM CUSTOMER c
JOIN BOOKING b 
ON c.CustomerID = b.CustomerID;


-- =========================================
-- SELECT QUERY 2
-- Count total bookings
-- =========================================

SELECT COUNT(*) AS TotalBookings
FROM BOOKING;


-- =========================================
-- SELECT QUERY 3
-- Calculate average ticket price
-- =========================================

SELECT AVG(TicketPrice) AS AveragePrice
FROM SHOWTIME;


-- =========================================
-- SELECT QUERY 4
-- Calculate total payments
-- =========================================

SELECT SUM(AmountPaid) AS TotalPayments
FROM PAYMENT;


-- =========================================
-- SELECT QUERY 5
-- Display bookings with more than 2 seats
-- =========================================

SELECT BookingID, CustomerID, NumberOfSeats
FROM BOOKING
WHERE NumberOfSeats > 2;


-- =========================================
-- SELECT QUERY 6
-- Display expensive showtimes
-- =========================================

SELECT ShowtimeID, TicketPrice
FROM SHOWTIME
WHERE TicketPrice > 50;


-- =========================================
-- SELECT QUERY 7
-- Display movies with languages using JOIN
-- =========================================

SELECT 
  m.Title,
  ml.Language
FROM MOVIE m
JOIN MOVIE_LANGUAGE ml
ON m.MovieID = ml.MovieID;


-- =========================================
-- SELECT QUERY 8
-- Display paid payments only
-- =========================================

SELECT PaymentID, AmountPaid, PaymentStatus
FROM PAYMENT
WHERE PaymentStatus = 'Paid';


-- =========================================
-- SELECT QUERY 9
-- Count bookings grouped by status
-- =========================================

SELECT Status, COUNT(*) AS TotalBookings
FROM BOOKING
GROUP BY Status;


-- =========================================
-- SELECT QUERY 10
-- Sum payments grouped by payment status
-- =========================================

SELECT PaymentStatus, SUM(AmountPaid) AS TotalAmount
FROM PAYMENT
GROUP BY PaymentStatus;


-- =========================================
-- SELECT QUERY 11
-- Display confirmed bookings only
-- =========================================

SELECT 
  c.FName,
  c.LName,
  b.BookingID,
  b.Status
FROM CUSTOMER c
JOIN BOOKING b
ON c.CustomerID = b.CustomerID
WHERE b.Status = 'Confirmed';


-- =========================================
-- AGGREGATION FUNCTIONS
-- =========================================

-- COUNT FUNCTION
SELECT COUNT(*) AS TotalBookings
FROM BOOKING;

-- AVG FUNCTION
SELECT AVG(TicketPrice) AS AveragePrice
FROM SHOWTIME;

-- SUM FUNCTION
SELECT SUM(AmountPaid) AS TotalPayments
FROM PAYMENT;