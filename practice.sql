-- to create database.
CREATE DATABASE practice_lab;

-- to use that database. 
USE practice_lab;

-- for showing all databsase. 
SHOW databases;

-- for showing all tables.
SHOW TABLES;

-- creating  the student table.
CREATE TABLE Students (
	student_id int,
    name varchar(100),
    email varchar(150),
    city varchar(100),
    marks decimal(5, 2),
    DOB date,
    created_at time);
    
    -- For inserting data in Student Table. 
    INSERT INTO Students value (23, "Nij", "nijbhavsar@gmail.com", "Navsari", 98, '2005-05-23', CURRENT_TIME);
    
     INSERT INTO Students values 
     (19, "Jil", "jilbhavsar@gmail.com", "Navsari", 89, '2001-12-19', current_time()),
     (05, "Jeet", "jeetbhavsar@gmail.com", "Baroda", 78, '2005-12-05', current_time());
     
    SELECT * from Students;
    
    -- for describing all the row datatype. 
    DESCRIBE Students;
    
    -- to add another column using ALTER.
    ALTER TABLE Students 
    ADD Phone DECIMAL;
    
    -- to change the column name "city" to "hometown".
    ALTER TABLE Students 
    RENAME COLUMN city to hometown;
    
    -- to drop column phone.
    ALTER TABLE Students 
    DROP COLUMN phone;