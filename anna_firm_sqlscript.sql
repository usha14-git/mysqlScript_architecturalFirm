-- Drop and create database
DROP DATABASE IF EXISTS anna_firm;
CREATE DATABASE anna_firm;

USE anna_firm;

-- ============================================
-- CLIENTS TABLE
-- ============================================

CREATE TABLE clients (
  clientId INT PRIMARY KEY,
  cname VARCHAR(30) NOT NULL,
  email VARCHAR(30) UNIQUE NOT NULL,
  password VARCHAR(30)
);

-- Describe table
DESC clients;

-- Insert records into clients
INSERT INTO clients (clientId, cname, email, password) VALUES
(1, 'John Smith', 'john.smith@gmail.com', 'pass123'),
(2, 'Emma Johnson', 'emma.johnson@gmail.com', 'emma@123'),
(3, 'Michael Brown', 'michael.brown@gmail.com', 'mike@456'),
(4, 'Sophia Davis', 'sophia.davis@gmail.com', 'sophia789'),
(5, 'William Wilson', 'william.wilson@gmail.com', 'will@321'),
(6, 'Olivia Taylor', 'olivia.taylor@gmail.com', 'olivia@111'),
(7, 'James Anderson', 'james.anderson@gmail.com', 'james@222'),
(8, 'Isabella Thomas', 'isabella.thomas@gmail.com', 'bella@333'),
(9, 'Daniel Moore', 'daniel.moore@gmail.com', 'daniel@444'),
(10, 'Mia Martin', 'mia.martin@gmail.com', 'mia@555');

-- View all clients
SELECT * FROM clients;

-- Find specific client
SELECT * FROM clients WHERE clientId = 5;

-- Update password
UPDATE clients 
SET password = 'newpass123' 
WHERE clientId = 3;


-- ============================================
-- MEETINGS TABLE
-- ============================================

CREATE TABLE meetings (
  meetingId INT PRIMARY KEY,
  meetingTopic VARCHAR(100) NOT NULL,
  numberOfPeople INT,
  meetingDate DATE,
  clientId INT,
  FOREIGN KEY (clientId) 
    REFERENCES clients(clientId)
    ON DELETE CASCADE
);


-- Insert records into meetings
INSERT INTO meetings (meetingId, meetingTopic, numberOfPeople, meetingDate, clientId) VALUES
(101, 'Project Kickoff', 5, '2026-06-10', 1),
(102, 'Requirement Discussion', 4, '2026-06-12', 1),
(103, 'Design Review', 3, '2026-06-15', 2),
(104, 'Sprint Planning', 6, '2026-06-18', 2),
(105, 'Client Feedback Session', 2, '2026-06-20', 3),
(106, 'Budget Discussion', 4, '2026-06-22', 4),
(107, 'Contract Finalization', 3, '2026-06-25', 4),
(108, 'Technical Demo', 5, '2026-06-28', 5),
(109, 'Progress Update', 3, '2026-07-01', 6),
(110, 'Final Delivery Meeting', 6, '2026-07-05', 6);

-- View meetings
SELECT * FROM meetings;

-- Insert and delete test record
INSERT INTO meetings (meetingId, meetingTopic, numberOfPeople, meetingDate, clientId)
VALUES (111, 'AI Project Discussion', 4, '2026-05-04', 10);

DELETE FROM meetings WHERE meetingId = 111;

-- ============================================
-- JOINS & QUERIES
-- ============================================

-- INNER JOIN: clients with meetings after June 15
SELECT c.cname, m.meetingTopic, m.meetingDate
FROM clients c
JOIN meetings m ON c.clientId = m.clientId
WHERE m.meetingDate > '2026-06-15'
ORDER BY m.meetingDate;

-- LEFT JOIN: count meetings per client
SELECT c.cname, COUNT(m.meetingId) AS meetingCount
FROM clients c
LEFT JOIN meetings m ON c.clientId = m.clientId
GROUP BY c.cname
ORDER BY meetingCount DESC;

-- SUM: total attendees for a specific client
SELECT c.clientId, c.cname, SUM(m.numberOfPeople) AS totalAttendees
FROM clients c
JOIN meetings m ON c.clientId = m.clientId
WHERE c.clientId = 6
GROUP BY c.clientId, c.cname
ORDER BY totalAttendees DESC;

-- AVG: average attendees for June meetings
SELECT c.cname, AVG(m.numberOfPeople) AS avgAttendees
FROM clients c
JOIN meetings m ON c.clientId = m.clientId
WHERE m.meetingDate >= '2026-06-01' 
  AND m.meetingDate < '2026-07-01'
GROUP BY c.cname
ORDER BY avgAttendees DESC;

-- HAVING: clients with more than 1 meeting
SELECT c.cname, COUNT(m.meetingId) AS meetingCount
FROM clients c
JOIN meetings m ON c.clientId = m.clientId
GROUP BY c.cname
HAVING COUNT(m.meetingId) > 1
ORDER BY meetingCount DESC;

-- INNER JOIN with filter: meetings with more than 4 attendees
SELECT c.cname, m.meetingTopic
FROM clients c
JOIN meetings m ON c.clientId = m.clientId
WHERE m.numberOfPeople > 4;

-- OUTER JOIN: clients without meetings
SELECT c.cname
FROM clients c
LEFT JOIN meetings m ON c.clientId = m.clientId
WHERE m.meetingId IS NULL;

-- subquery: clients with meetings in June
SELECT cname
FROM clients
WHERE clientId IN (
  SELECT clientId
  FROM meetings
  WHERE meetingDate >= '2026-06-01'
    AND meetingDate < '2026-07-01'
);

