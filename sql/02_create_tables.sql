-- ============================================================
-- Hospital Management Database System
-- People and Hospital Management Subsystem
-- ============================================================

USE Bradley_Hospital;

-- Role Table
CREATE TABLE Role (
    Role_ID INT PRIMARY KEY AUTO_INCREMENT,
    Role_Name VARCHAR(50) NOT NULL,
    Role_Description VARCHAR(255)
);

-- Permission Table
CREATE TABLE Permission (
    Permission_ID INT PRIMARY KEY AUTO_INCREMENT,
    Role_ID INT,
    Permission_Name VARCHAR(50),
    Module VARCHAR(50),
    FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

-- User Table
CREATE TABLE User (
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL,
    Role_ID INT,
    Name VARCHAR(100),
    Mobile VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255),
    FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

-- Employee Table
CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Position VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Start_Date DATE,
    End_Date DATE,
    Salary DECIMAL(10, 2),
    Role_ID INT,
    FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

-- Patient Table
CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Date_of_Birth DATE,
    Gender ENUM('Male', 'Female', 'Other'),
    Address VARCHAR(255),
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Insurance_ID INT
);

-- Insurance Table
CREATE TABLE Insurance (
    Insurance_ID INT PRIMARY KEY AUTO_INCREMENT,
    Company_Name VARCHAR(100) NOT NULL,
    Start_Date DATE,
    End_Date DATE,
    Coverage_Details VARCHAR(255)
);

-- Doctor Table
CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50),
    Mobile VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    License_Number VARCHAR(50),
    Address VARCHAR(255)
);

-- Hospital Table
CREATE TABLE Hospital (
    Hospital_ID INT PRIMARY KEY AUTO_INCREMENT,
    Hospital_Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50),
    Address VARCHAR(255),
    Contact_Number VARCHAR(15)
);
