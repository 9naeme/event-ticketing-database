Event Ticketing Database Management System

A relational database project built with MySQL to manage events, attendees, and ticket purchases.

Project Overview

This project demonstrates how a database can be designed to support an event ticketing platform. It stores event information, attendee details, and ticket transactions while maintaining relationships between the tables.

Database Structure

The database contains three main tables:

- **Event:** Stores event names, venues, dates, and capacity.
- **Attendee:** Stores attendee names, email addresses, phone numbers, and cities.
- **Ticket:** Stores ticket purchases, ticket types, payment amounts, purchase dates, and payment statuses.

SQL Concepts Demonstrated

- Database and table creation
- Primary keys and foreign keys
- UNIQUE, CHECK, and DEFAULT constraints
- Inserting records
- SELECT queries and filtering with WHERE
- Sorting with ORDER BY
- Pattern matching with LIKE
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions such as COUNT and SUM
- UPDATE and DELETE operations

Technologies Used

- MySQL
- SQL

How to Run

1. Install MySQL Server and MySQL Workbench.
2. Download `event_ticketing.sql` from this repository.
3. Open the file in MySQL Workbench.
4. Execute the script to create the database, tables, sample records, and queries.

Repository Contents

- `event_ticketing.sql` — Database schema, sample data, and SQL queries.

Project Type

Academic Group Project — Group 9, Event Ticketing Database Management System.
