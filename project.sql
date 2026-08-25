CREATE DATABASE airline_system;
USE airline_system;

CREATE TABLE Passenger (
    Passenger_ID   INT PRIMARY KEY AUTO_INCREMENT,
    Name           VARCHAR(100) NOT NULL,
    Email          VARCHAR(100),
    Phone          VARCHAR(20)
);
 

CREATE TABLE Airport (
    Airport_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name       VARCHAR(100) NOT NULL,
    Location   VARCHAR(100) NOT NULL
);
 

CREATE TABLE Aircraft (
    Aircraft_ID   INT PRIMARY KEY AUTO_INCREMENT,
    Model         VARCHAR(50) NOT NULL,
    Capacity      INT NOT NULL,
    Manufacturer  VARCHAR(100),
    Status        VARCHAR(50) 
);
 

CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name        VARCHAR(100) NOT NULL,
    Phone       VARCHAR(20),
    Role        VARCHAR(50) NOT NULL
);
 

CREATE TABLE Flight (
    Flight_ID    INT PRIMARY KEY AUTO_INCREMENT,
    Flight_No    VARCHAR(20) NOT NULL,
    Time         TIME NOT NULL,
    Date         DATE NOT NULL,
    Airport_ID   INT NOT NULL,
    Aircraft_ID  INT NOT NULL,
    
    CONSTRAINT fk_flight_airport
        FOREIGN KEY (Airport_ID) 
        REFERENCES Airport(Airport_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
        
    CONSTRAINT fk_flight_aircraft
        FOREIGN KEY (Aircraft_ID)
        REFERENCES Aircraft(Aircraft_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
 

CREATE TABLE Booking (
    Booking_ID    INT PRIMARY KEY AUTO_INCREMENT,
    Booking_Date  DATE NOT NULL,
    Passenger_ID  INT NOT NULL,
    Flight_ID     INT NOT NULL,
    
    CONSTRAINT fk_booking_passenger
        FOREIGN KEY (Passenger_ID)
        REFERENCES Passenger(Passenger_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
        
    CONSTRAINT fk_booking_flight
        FOREIGN KEY (Flight_ID)
        REFERENCES Flight(Flight_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 

CREATE TABLE Notification (
    Notification_ID INT PRIMARY KEY AUTO_INCREMENT,
    Type            VARCHAR(50) NOT NULL,
    Message         VARCHAR(255),
    Passenger_ID    INT NOT NULL,
    
    CONSTRAINT fk_notification_passenger
        FOREIGN KEY (Passenger_ID)
        REFERENCES Passenger(Passenger_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 

CREATE TABLE FlightEmployee (
    Employee_ID INT NOT NULL,
    Flight_ID   INT NOT NULL,
    
    PRIMARY KEY (Employee_ID, Flight_ID),
    
    CONSTRAINT fk_fe_employee
        FOREIGN KEY (Employee_ID)
        REFERENCES Employee(Employee_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
        
    CONSTRAINT fk_fe_flight
        FOREIGN KEY (Flight_ID)
        REFERENCES Flight(Flight_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 

CREATE TABLE Payment (
    Payment_ID      INT PRIMARY KEY AUTO_INCREMENT,
    Amount          DECIMAL(10,2) NOT NULL,
    Payment_Date    DATE NOT NULL,
    Payment_Method  VARCHAR(50) NOT NULL,
    Status          VARCHAR(50),
    Booking_ID      INT NOT NULL,
    
    CONSTRAINT fk_payment_booking
        FOREIGN KEY (Booking_ID)
        REFERENCES Booking(Booking_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 

CREATE TABLE Ticket (
    Ticket_ID   INT PRIMARY KEY AUTO_INCREMENT,
    Issue_Date  DATE NOT NULL,
    Seat_No     VARCHAR(10) NOT NULL,
    Class       VARCHAR(20) NOT NULL,
    Price       DECIMAL(10,2) NOT NULL,
    Booking_ID  INT NOT NULL,
    
    CONSTRAINT fk_ticket_booking
        FOREIGN KEY (Booking_ID)
        REFERENCES Booking(Booking_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 
CREATE TABLE LoyaltyProgram (
    Loyalty_ID    INT PRIMARY KEY AUTO_INCREMENT,
    Tier          VARCHAR(50) NOT NULL,
    Points        INT DEFAULT 0,
    Passenger_ID  INT UNIQUE NOT NULL,  -- UNIQUE عشان الـ 1:1
    
    CONSTRAINT fk_loyalty_passenger
        FOREIGN KEY (Passenger_ID)
        REFERENCES Passenger(Passenger_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 

 

INSERT INTO Passenger (Passenger_ID, Name, Email, Phone) VALUES
(1, 'Sara Ahmed',  'sara@example.com',  '0500000001'),
(2, 'Ali Hassan',  'ali@example.com',   '0500000002'),
(3, 'Mona Saleh',  'mona@example.com',  '0500000003');
 

INSERT INTO Airport (Airport_ID, Name, Location) VALUES
(1, 'King Khalid International Airport', 'Riyadh'),
(2, 'King Abdulaziz International Airport', 'Jeddah');
 

INSERT INTO Aircraft (Aircraft_ID, Model, Capacity, Manufacturer, Status) VALUES
(1, 'Airbus A320', 180, 'Airbus', 'Active'),
(2, 'Boeing 777',  350, 'Boeing', 'Active');
 

INSERT INTO Employee (Employee_ID, Name, Phone, Role) VALUES
(1, 'Captain Khaled',  '0551111111', 'Pilot'),
(2, 'Omar Ibrahim',    '0552222222', 'Cabin Crew'),
(3, 'Laila Mohammed',  '0553333333', 'Cabin Crew');
 

INSERT INTO Flight (Flight_ID, Flight_No, Time, Date, Airport_ID, Aircraft_ID) VALUES
(1, 'SV101', '08:30:00', '2025-01-10', 1, 1),
(2, 'SV202', '14:15:00', '2025-01-11', 1, 2),
(3, 'SV303', '21:00:00', '2025-01-12', 2, 2);
 

INSERT INTO Booking (Booking_ID, Booking_Date, Passenger_ID, Flight_ID) VALUES
(1, '2025-01-01', 1, 1),
(2, '2025-01-02', 2, 2),
(3, '2025-01-03', 3, 3);
 

INSERT INTO Notification (Notification_ID, Type, Message, Passenger_ID) VALUES
(1, 'Delay',      'Your flight SV101 is delayed by 30 minutes.', 1),
(2, 'Reminder',   'Check-in is now open for your flight SV202.',  2),
(3, 'Promotion',  'You have a special discount on your next trip.', 3);
 

INSERT INTO FlightEmployee (Employee_ID, Flight_ID) VALUES
(1, 1),  
(2, 1),  
(2, 2), 
(3, 2),  
(3, 3);  
 

INSERT INTO Payment (Payment_ID, Amount, Payment_Date, Payment_Method, Status, Booking_ID) VALUES
(1, 750.00, '2025-01-01', 'Credit Card', 'Completed', 1),
(2, 980.50, '2025-01-02', 'Credit Card', 'Completed', 2),
(3, 650.00, '2025-01-03', 'Cash',        'Pending',   3);
 

INSERT INTO Ticket (Ticket_ID, Issue_Date, Seat_No, Class, Price, Booking_ID) VALUES
(1, '2025-01-01', '12A', 'Economy', 750.00, 1),
(2, '2025-01-02', '5B',  'Business', 980.50, 2),
(3, '2025-01-03', '20C', 'Economy', 650.00, 3);
 

INSERT INTO LoyaltyProgram (Loyalty_ID, Tier, Points, Passenger_ID) VALUES
(1, 'Silver',  1200, 1),
(2, 'Gold',    3500, 2),
(3, 'Bronze',   300, 3);

SELECT * FROM Passenger;
SELECT * FROM Airport;
SELECT * FROM Aircraft;
SELECT * FROM Employee;
SELECT * FROM Flight;
SELECT * FROM Booking;
SELECT * FROM Notification;
SELECT * FROM FlightEmployee;
SELECT * FROM Payment;
SELECT * FROM Ticket;
SELECT * FROM LoyaltyProgram;
 
SELECT * FROM Passenger WHERE Name LIKE 'S%';
SELECT Email FROM Passenger WHERE Phone IS NOT NULL;
SELECT * FROM Passenger ORDER BY Name ASC;
SELECT DISTINCT Email FROM Passenger;
SELECT * FROM Passenger WHERE Passenger_ID IN (1,2);
 
SELECT * FROM Airport WHERE Location='Riyadh';
SELECT Name FROM Airport ORDER BY Name DESC;
SELECT DISTINCT Location FROM Airport;
SELECT * FROM Airport WHERE Airport_ID BETWEEN 1 AND 5;
SELECT * FROM Airport WHERE Name LIKE '%International%';
 
SELECT * FROM Aircraft WHERE Capacity > 200;
SELECT Model FROM Aircraft ORDER BY Model;
SELECT * FROM Aircraft WHERE Manufacturer='Airbus';
SELECT * FROM Aircraft WHERE Status='Active';
SELECT DISTINCT Manufacturer FROM Aircraft;
 
SELECT * FROM Employee WHERE Role='Pilot';
SELECT * FROM Employee ORDER BY Name;
SELECT DISTINCT Role FROM Employee;
SELECT * FROM Employee WHERE Phone LIKE '055%';
SELECT * FROM Employee WHERE Employee_ID IN (1,3);
  
 SELECT * FROM Flight WHERE Date='2025-01-10';
SELECT * FROM Flight ORDER BY Time DESC;
SELECT DISTINCT Airport_ID FROM Flight;
SELECT Flight_No FROM Flight WHERE Flight_No LIKE 'SV%';
SELECT * FROM Flight WHERE Airport_ID IN (1);
 
SELECT * FROM Booking WHERE Booking_Date > '2025-01-01';
SELECT DISTINCT Passenger_ID FROM Booking;
SELECT * FROM Booking ORDER BY Booking_Date DESC;
SELECT * FROM Booking WHERE Flight_ID = 2;
SELECT * FROM Booking WHERE Booking_ID BETWEEN 1 AND 3;
 
 SELECT * FROM Notification WHERE Type='Delay';
SELECT Message FROM Notification ORDER BY Notification_ID DESC;
SELECT DISTINCT Type FROM Notification;
SELECT * FROM Notification WHERE Passenger_ID IN (1,2);
SELECT * FROM Notification WHERE Message LIKE '%flight%';
 
 SELECT * FROM FlightEmployee WHERE Employee_ID=1;
SELECT DISTINCT Employee_ID FROM FlightEmployee;
SELECT DISTINCT Flight_ID FROM FlightEmployee;
SELECT * FROM FlightEmployee ORDER BY Employee_ID;
SELECT * FROM FlightEmployee WHERE Flight_ID IN (1,2);

SELECT * FROM Payment WHERE Amount > 700;
SELECT DISTINCT Payment_Method FROM Payment;
SELECT Payment_ID, Amount FROM Payment ORDER BY Amount DESC;
SELECT * FROM Payment WHERE Status='Completed';
SELECT * FROM Payment WHERE Payment_Method LIKE '%Card%';

SELECT * FROM Ticket WHERE Class='Economy';
SELECT DISTINCT Class FROM Ticket;
SELECT * FROM Ticket ORDER BY Price DESC;
SELECT * FROM Ticket WHERE Seat_No LIKE '1%';
SELECT * FROM Ticket WHERE Booking_ID IN (1,2);
 
SELECT * FROM LoyaltyProgram WHERE Tier='Gold';
SELECT DISTINCT Tier FROM LoyaltyProgram;
SELECT * FROM LoyaltyProgram ORDER BY Points DESC;
SELECT * FROM LoyaltyProgram WHERE Points > 500;
SELECT * FROM LoyaltyProgram WHERE Passenger_ID IN (1,2);
 
 SELECT COUNT(*) FROM Passenger;
SELECT MAX(Passenger_ID) FROM Passenger;
 
SELECT COUNT(*) FROM Airport;
SELECT MIN(Airport_ID) FROM Airport;
 
SELECT AVG(Capacity) FROM Aircraft;
SELECT COUNT(*) FROM Aircraft;
 
SELECT COUNT(*) FROM Employee;
SELECT MIN(Employee_ID) FROM Employee;
 
SELECT COUNT(*) FROM Flight;
SELECT MAX(Flight_ID) FROM Flight;
 
SELECT COUNT(*) FROM Booking;
SELECT MAX(Booking_ID) FROM Booking;
 
SELECT COUNT(*) FROM Notification;
SELECT COUNT(Type) FROM Notification;
 
SELECT COUNT(*) FROM FlightEmployee;
SELECT COUNT(Employee_ID) FROM FlightEmployee;
 
SELECT SUM(Amount) FROM Payment;
SELECT AVG(Amount) FROM Payment;
 
SELECT AVG(Price) FROM Ticket;
SELECT COUNT(*) FROM Ticket;
 
SELECT COUNT(*) FROM LoyaltyProgram;
SELECT MAX(Points) FROM LoyaltyProgram;
 
 SELECT Passenger.Name, Flight.Flight_No
FROM Passenger
JOIN Booking ON Passenger.Passenger_ID = Booking.Passenger_ID
JOIN Flight ON Flight.Flight_ID = Booking.Flight_ID;
 
SELECT Employee.Name, Flight.Flight_No
FROM FlightEmployee
JOIN Employee ON Employee.Employee_ID = FlightEmployee.Employee_ID
JOIN Flight ON Flight.Flight_ID = FlightEmployee.Flight_ID;
 
CREATE VIEW PassengerFlights AS
SELECT Passenger.Name, Flight.Flight_No, Booking.Booking_Date
FROM Passenger
JOIN Booking ON Passenger.Passenger_ID = Booking.Passenger_ID
JOIN Flight ON Booking.Flight_ID = Flight.Flight_ID;

SELECT Flight_ID, COUNT(*) AS StaffCount
FROM FlightEmployee
GROUP BY Flight_ID
HAVING COUNT(*) >= 1;


DELIMITER //

CREATE TRIGGER UpdatePoints
AFTER INSERT ON Payment
FOR EACH ROW
BEGIN
    UPDATE LoyaltyProgram
    SET Points = Points + 100
    WHERE Passenger_ID = (
        SELECT Passenger_ID
        FROM Booking
        WHERE Booking_ID = NEW.Booking_ID
    );
END //

DELIMITER ;

SELECT * FROM Passenger;
