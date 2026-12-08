CREATE DATABASE event_ticketing_db;
USE event_ticketing_db;

CREATE TABLE Event (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    venue VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    capacity INT CHECK (capacity > 0)
);

CREATE TABLE Attendee (
    attendee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE Ticket (
    ticket_id INT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    ticket_type VARCHAR(10) CHECK (ticket_type IN ('Regular', 'VIP', 'VVIP')),
    amount_paid DECIMAL(10,2) CHECK (amount_paid > 0),
    purchase_date DATE NOT NULL,
    payment_status VARCHAR(10) DEFAULT 'Paid' CHECK (payment_status IN ('Paid', 'Pending', 'Refunded')),
    FOREIGN KEY (event_id) REFERENCES Event(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendee(attendee_id)
);

INSERT INTO Event (event_id, event_name, venue, event_date, capacity) VALUES
(1, 'Lagos Afrobeats Live', 'Eko Convention Centre', '2026-12-18', 2500),
(2, 'Detty December Comedy Gala', 'Eko Convention Centre', '2026-12-26', 1800),
(3, 'Island Jazz & Soul Night', 'Terra Kulture Arena', '2026-12-12', 450),
(4, 'Victoria Island Food & Wine Fest', 'Landmark Beach Centre', '2026-12-20', 3000),
(5, 'Classical Symphony Showcase', 'Muson Centre', '2026-12-15', 800),
(6, 'Lagos Design & Tech Expo', 'Landmark Beach Centre', '2027-01-14', 1200);

INSERT INTO Attendee (attendee_id, full_name, email, phone, city) VALUES
(1, 'Chidinma Okafor', 'chidinma.okafor@example.com', '08031112233', 'Lagos'),
(2, 'Tunde Adeyemi', 'tunde.adeyemi@example.com', '08052223344', 'Lagos'),
(3, 'Zainab Bello', 'zainab.bello@example.com', '08093334455', 'Abuja'),
(4, 'Emeka Nwosu', 'emeka.nwosu@example.com', '07014445566', 'Port Harcourt'),
(5, 'Kemi Ajayi', 'kemi.ajayi@example.com', '08125556677', 'Lagos'),
(6, 'Ibrahim Musa', 'ibrahim.musa@example.com', '08026667788', 'Ibadan');

INSERT INTO Ticket (ticket_id, event_id, attendee_id, ticket_type, amount_paid, purchase_date, payment_status) VALUES
(1, 1, 1, 'VIP', 75000.00, '2026-11-02', 'Paid'),
(2, 1, 2, 'Regular', 25000.00, '2026-11-04', 'Paid'),
(3, 2, 1, 'VVIP', 150000.00, '2026-11-06', 'Paid'),
(4, 2, 3, 'VIP', 80000.00, '2026-11-08', 'Pending'),
(5, 3, 4, 'Regular', 20000.00, '2026-11-10', 'Paid'),
(6, 4, 5, 'VIP', 50000.00, '2026-11-12', 'Refunded'),
(7, 5, 2, 'Regular', 15000.00, '2026-11-14', 'Paid');


SELECT e.event_name, t.ticket_type, t.amount_paid
FROM Ticket t
JOIN Event e ON t.event_id = e.event_id
JOIN Attendee a ON t.attendee_id = a.attendee_id
WHERE a.full_name = 'Chidinma Okafor';

SELECT ticket_id, event_id, attendee_id, ticket_type, amount_paid, purchase_date
FROM Ticket
WHERE payment_status = 'Paid'
ORDER BY amount_paid DESC;

SELECT event_id, event_name, venue, event_date, capacity
FROM Event
WHERE event_name LIKE '%Jazz%';

SELECT t.ticket_id, a.full_name AS attendee_name, e.event_name, e.venue, t.ticket_type, t.amount_paid
FROM Ticket t
INNER JOIN Attendee a ON t.attendee_id = a.attendee_id
INNER JOIN Event e ON t.event_id = e.event_id;

SELECT e.event_id, e.event_name, e.venue, t.ticket_id, t.ticket_type, t.amount_paid, t.payment_status
FROM Event e
LEFT JOIN Ticket t ON e.event_id = t.event_id;

SELECT e.venue, COUNT(t.ticket_id) AS tickets_sold
FROM Event e
JOIN Ticket t ON e.event_id = t.event_id
GROUP BY e.venue
HAVING COUNT(t.ticket_id) > 2;

SELECT e.event_id, e.event_name, COALESCE(SUM(t.amount_paid), 0.00) AS total_revenue
FROM Event e
LEFT JOIN Ticket t ON e.event_id = t.event_id
GROUP BY e.event_id, e.event_name
ORDER BY total_revenue DESC;



UPDATE Ticket
SET payment_status = 'Refunded'
WHERE ticket_id = 4;

DELETE FROM Event
WHERE event_id = 6;

DELETE FROM Event
WHERE event_id = 1;


