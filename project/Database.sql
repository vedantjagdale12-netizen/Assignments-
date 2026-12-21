CREATE database Project;
SHOW DATABASES;
use project;
create table courses(course_id INT PRIMARY KEY,course_name VARCHAR(50),
Description TEXT,start_date DATE,end_date DATE,
total_planned_hours decimal(8,3),status enum('Planned','Ongoing','cancelled','completed'));



CREATE TABLE Users(user_id INT PRIMARY KEY,name VARCHAR(100),
email VARCHAR(100),password VARCHAR(255) NOT NULL UNIQUE,
phone varchar(15),designation varchar(100),
role enum('ADMIN','STAFF'),status enum('ACTIVE','INACTIVE'))
;


CREATE TABLE modules(module_id INT PRIMARY KEY,course_id INT,
module_name VARCHAR(150),description TEXT,
planned_hours DECIMAL(8,2),status ENUM('ongoing','planned','cancelled'),
FOREIGN KEY(course_id) REFERENCES courses(course_id));



CREATE TABLE schedules(schedule_id INT PRIMARY KEY,course_id INT,
module_id INT,staff_id INT,schedule_date DATE,start_time TIME,
end_time TIME,session_type ENUM('Theory','practical') NOT NULL,topic VARCHAR(255),
status enum('schedule','complete','cancelled'),created_by INt,created_at timestamp,
FOREIGN KEY(course_id) references courses(course_id)
,foreign key(module_id) references modules(module_id));



CREATE TABLE teaching_logs(log_id INT,schedule_id INT,
staff_id INT,topics_covered TEXT,actual_start_time TIME,
actual_end_time TIME,hours_completed DECIMAL(5,2),remarks TEXT,
status ENUM('submitted','approved','rejected'),reviewed_by INT,rejection_reason text,reviewed_at timestamp,
submitted_at timestamp,updated_at timestamp,
foreign key(schedule_id) references schedules(schedule_id));
show tables;








INSERT INTO courses VALUES
(1, 'Full Stack Development', 'MERN Stack Training',
'2026-01-01', '2026-04-30', 120.000, 'Ongoing'),

(2, 'Python Programming', 'Python from basics to advanced',
'2026-02-01', '2026-05-30', 100.000, 'Planned'),

(3, 'Java Programming', 'Core Java and Advanced Java',
'2026-01-15', '2026-04-15', 90.000, 'Ongoing'),

(4, 'Data Science', 'Data Analysis and Machine Learning',
'2026-03-01', '2026-07-30', 150.000, 'Planned'),

(5, 'Database Management', 'SQL and Database Concepts',
'2025-08-01', '2025-12-30', 80.000, 'completed');


INSERT INTO Users VALUES
(1, 'Rahul Patil', 'rahul@gmail.com', 'rahul123',
'9876543210', 'Project Manager', 'ADMIN', 'ACTIVE'),

(2, 'Priya Sharma', 'priya@gmail.com', 'priya123',
'9876543211', 'Java Trainer', 'STAFF', 'ACTIVE'),

(3, 'Amit Kulkarni', 'amit@gmail.com', 'amit123',
'9876543212', 'Python Trainer', 'STAFF', 'ACTIVE'),

(4, 'Sneha Joshi', 'sneha@gmail.com', 'sneha123',
'9876543213', 'MERN Trainer', 'STAFF', 'ACTIVE'),

(5, 'Akash Patil', 'akash@gmail.com', 'akash123',
'9876543214', 'Data Science Trainer', 'STAFF', 'INACTIVE');



INSERT INTO modules VALUES(1, 1, 'HTML and CSS', 'Introduction to HTML and CSS', 20.00, 'ongoing'),

(2, 1, 'JavaScript', 'JavaScript fundamentals and ES6', 30.00, 'ongoing'),

(3, 1, 'React JS', 'Frontend development using React', 35.00, 'planned'),

(4, 2, 'Python Basics', 'Variables, loops and functions', 25.00, 'planned'),

(5, 2, 'Python OOP', 'Object oriented programming', 30.00, 'planned'),

(6, 3, 'Core Java', 'Java fundamentals and OOP concepts', 40.00, 'ongoing'),

(7, 4, 'Machine Learning', 'Introduction to ML algorithms', 50.00, 'planned'),
(8, 5, 'SQL Queries', 'SQL commands and joins', 30.00, 'cancelled');







INSERT INTO schedules VALUES
(1, 1, 1, 4, '2026-12-15', '10:00:00', '12:00:00',
'Theory', 'Introduction to HTML', 'complete', 1, CURRENT_TIMESTAMP),

(2, 1, 2, 4, '2026-12-16', '10:00:00', '12:00:00',
'practical', 'JavaScript Variables', 'complete', 1, CURRENT_TIMESTAMP),

(3, 1, 2, 4, '2026-12-17', '10:00:00', '12:00:00',
'Theory', 'JavaScript Functions', 'complete', 1, CURRENT_TIMESTAMP),

(4, 3, 6, 2, '2026-12-18', '11:00:00', '13:00:00',
'Theory', 'Java OOP Concepts', 'complete', 1, CURRENT_TIMESTAMP),

(5, 2, 4, 3, '2026-12-22', '10:00:00', '12:00:00',
'practical', 'Python Loops', 'schedule', 1, CURRENT_TIMESTAMP),

(6, 4, 7, 5, '2026-12-23', '14:00:00', '16:00:00',
'Theory', 'Introduction to Machine Learning', 'schedule', 1, CURRENT_TIMESTAMP);




INSERT INTO teaching_logs VALUES
(1, 1, 4, 'HTML Introduction and Basic Tags',
'10:00:00', '12:00:00', 2.00,
'All topics completed successfully',
'approved', 1, NULL, CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(2, 2, 4, 'JavaScript Variables and Data Types',
'10:05:00', '12:00:00', 1.92,
'Practical examples demonstrated',
'approved', 1, NULL, CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(3, 3, 4, 'JavaScript Functions',
'10:00:00', '11:45:00', 1.75,
'Some topics need revision',
'submitted', NULL, NULL, NULL,
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(4, 4, 2, 'OOP Concepts in Java',
'11:00:00', '13:00:00', 2.00,
'Inheritance and polymorphism covered',
'rejected', 1, 'Please provide more detailed remarks',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


SELECT * FROM courses;

SELECT * FROM Users;

SELECT * FROM modules;

SELECT * FROM schedules;

SELECT * FROM teaching_logs;