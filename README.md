Airline Management System (AMS)

A relational database project that models the core operations of an airline — passengers, flights, bookings, payments, and loyalty rewards.

About

The Airline Management System (AMS) is a centralized database that manages flight scheduling, passenger reservations, employee assignments, ticketing, payments, and a customer loyalty program — replacing manual, disconnected processes that lead to data duplication and booking errors.

Database Schema

The database consists of 11 tables:

	•	Passenger — passenger contact information
	•	Airport — airport details and locations
	•	Aircraft — aircraft models, capacity, and status
	•	Employee — airline staff (pilots, cabin crew)
	•	Flight — flight schedules linked to airports and aircraft
	•	Booking — passenger flight reservations
	•	Ticket — issued tickets with seat, class, and price
	•	Payment — payment records linked to bookings
	•	Notification — passenger alerts (delays, reminders, promotions)
	•	FlightEmployee — many-to-many staff-to-flight assignments
	•	LoyaltyProgram — passenger loyalty tiers and points (1:1 with Passenger)

Entity Relationships

	•	Passenger → Booking (1:M) — a passenger can make many bookings
	•	Booking → Ticket (1:M) — a booking can include many tickets
	•	Booking → Payment (1:M) — a booking can have one or more payments
	•	Passenger → Notification (1:M) — a passenger can receive many notifications
	•	Passenger → LoyaltyProgram (1:1) — each passenger has exactly one loyalty record
	•	Flight → Booking (1:M) — a flight can have many bookings
	•	Employee ↔ Flight (M:N) — handled through the FlightEmployee table
	•	Airport → Flight (1:M) — an airport can have many departing flights
	•	Aircraft → Flight (1:M) — an aircraft can be used for many flights

Features

	•	Relational Design — primary/foreign key constraints with ON DELETE / ON UPDATE rules across all relationships
	•	Sample Data — pre-populated records for testing and demonstration
	•	Queries — a full set of SELECT statements covering filtering, sorting, pattern matching, and range conditions
	•	Aggregate Functions — COUNT, SUM, AVG, MIN, MAX across multiple tables
	•	Joins — multi-table joins linking passengers, bookings, and flights, and staff to flights
	•	View — PassengerFlights view combining passenger, booking, and flight data
	•	Trigger — UpdatePoints automatically adds loyalty points to a passenger’s account after every completed payment
Tech Stack

	•	Database: MySQL

How to Run

	1.	Import project.sql into a MySQL server (via MySQL Workbench, phpMyAdmin, or the command line)
	2.	The script creates the database, tables, relationships, sample data, views, and triggers automatically
Author

Developed by Ranyah Alharbi.
Instructor: Dr. Amal Albalawi

Course
CS351 — Fundamentals of Database Systems
