CREATE DATABASE employee_data_breach;
USE employee_data_breach;

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
name VARCHAR(50),
department VARCHAR(50),
role VARCHAR(50),
manager_id INT
);

INSERT INTO employees VALUES
(1,'Amit','Finance','Analyst',10),
(2,'Rohit','Finance','Analyst',10),
(3,'Sneha','Finance','Manager',NULL),
(4,'Kunal','Engineering','Developer',11),
(5,'Priya','HR','Executive',12),
(6,'Arjun','Finance','Analyst',10),
(7,'Neha','Finance','Analyst',10),
(8,'Vikas','Engineering','Developer',11),
(9,'Pooja','Finance','Analyst',10),
(10,'Ravi','Finance','Director',NULL);

CREATE TABLE system_logins (
login_id INT PRIMARY KEY,
employee_id INT,
login_time DATETIME,
logout_time DATETIME,
ip_address VARCHAR(20),
device_id VARCHAR(20)
);

INSERT INTO system_logins VALUES
(1,1,'2024-06-01 21:00','2024-06-01 22:00','192.168.1.1','D1'),
(2,2,'2024-06-01 21:30','2024-06-01 22:30','192.168.1.2','D2'),
(3,3,'2024-06-01 20:00','2024-06-01 21:00','192.168.1.3','D3'),
(4,6,'2024-06-02 01:45','2024-06-02 03:00','10.0.0.5','D9'),
(5,7,'2024-06-01 22:00','2024-06-01 23:00','192.168.1.7','D7'),
(6,9,'2024-06-01 21:15','2024-06-01 22:15','192.168.1.9','D9'),
(7,6,'2024-06-01 10:00','2024-06-01 18:00','192.168.1.6','D6');

CREATE TABLE file_access_logs (
access_id INT PRIMARY KEY,
employee_id INT,
file_name VARCHAR(100),
access_type VARCHAR(20),
access_time DATETIME,
file_size_mb INT
);

INSERT INTO file_access_logs VALUES
(1,1,'budget.xlsx','view','2024-06-01 21:10',5),
(2,2,'report.xlsx','download','2024-06-01 21:40',10),
(3,6,'financial_forecast.xlsx','download','2024-06-02 02:10',500),
(4,7,'budget.xlsx','view','2024-06-01 22:10',5),
(5,9,'budget.xlsx','view','2024-06-01 21:20',5);


CREATE TABLE vpn_logs (
   vpn_id INT PRIMARY KEY,
   employee_id INT,
   connect_time DATETIME,
   disconnect_time DATETIME,
   location VARCHAR(50)
);

INSERT INTO vpn_logs VALUES
(1,1,'2024-06-01 21:00','2024-06-01 22:00','Delhi'),
(2,2,'2024-06-01 21:30','2024-06-01 22:30','Delhi'),
(3,6,'2024-06-02 01:40','2024-06-02 03:10','Unknown'),
(4,7,'2024-06-01 22:00','2024-06-01 23:00','Mumbai');



CREATE TABLE email_logs (
   email_id INT PRIMARY KEY,
   employee_id INT,
   recipient VARCHAR(100),
   sent_time DATETIME,
   attachment_size_mb INT
);

INSERT INTO email_logs VALUES
(1,1,'boss@company.com','2024-06-01 21:30',2),
(2,2,'team@company.com','2024-06-01 21:45',5),
(3,6,'external@gmail.com','2024-06-02 02:20',480),
(4,7,'friend@gmail.com','2024-06-01 22:30',1);


CREATE TABLE badge_logs (
   badge_id INT PRIMARY KEY,
   employee_id INT,
   entry_time DATETIME,
   exit_time DATETIME
);

INSERT INTO badge_logs VALUES
(1,1,'2024-06-01 09:00','2024-06-01 18:00'),
(2,2,'2024-06-01 09:30','2024-06-01 18:30'),
(3,6,'2024-06-01 09:00','2024-06-01 17:00'),
(4,7,'2024-06-01 10:00','2024-06-01 18:00'),
(5,9,'2024-06-01 09:00','2024-06-01 18:00');

-- Logged in & logged out Time
SELECT e.employee_id, e.name, s.login_time, s.logout_time FROM system_logins s
JOIN employees e ON s.employee_id = e.employee_id
;

-- File Name & Access Type
SELECT e.employee_id, e.name, f.file_name, f.access_type, f.access_time FROM file_access_logs f
JOIN employees e ON f.employee_id = e.employee_id
;

-- downloaded file size 
SELECT e.employee_id, e.name, f.file_name, f.file_size_mb FROM file_access_logs f
JOIN employees e ON f.employee_id = e.employee_id
;

-- Email attachments
SELECT e.employee_id, e.name, em.recipient, em.attachment_size_mb, em.sent_time FROM email_logs em
JOIN employees e ON em.employee_id = e.employee_id;


-- The Insider Data Breach
SELECT e.employee_id, e.name, s.login_time, f.file_name, file_size_mb, em.recipient, em.attachment_size_mb, v.location FROM employees e
JOIN system_logins s ON e.employee_id = s.employee_id
JOIN file_access_logs f ON e.employee_id = f.employee_id
JOIN email_logs em ON e.employee_id = em.employee_id
JOIN vpn_logs v ON e.employee_id = v.employee_id
WHERE s.login_time BETWEEN '2024-06-02 01:30:00' AND '2024-06-02 03:00:00'
AND f.file_name = 'financial_forecast.xlsx'
AND f.file_size_mb > 100
AND em.attachment_size_mb > 100;

