CREATE DATABASE SupportDB;
GO
USE SupportDB;
GO
CREATE TABLE devices (serial_no VARCHAR(20), model VARCHAR(30), factory VARCHAR(30), built_at DATETIME2);
CREATE TABLE test_results (test_id INT IDENTITY PRIMARY KEY, serial_no VARCHAR(20), station VARCHAR(20),
    result VARCHAR(4), error_code VARCHAR(10), tested_at DATETIME2);
CREATE TABLE tickets (ticket_id INT IDENTITY PRIMARY KEY, serial_no VARCHAR(20), issue VARCHAR(100),
    priority VARCHAR(10), status VARCHAR(10), opened_at DATETIME2, closed_at DATETIME2 NULL);
