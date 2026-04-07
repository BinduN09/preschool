-- Preschool Enrollment System Database Schema
-- Database: preschooldb

CREATE DATABASE IF NOT EXISTS preschooldb;
USE preschooldb;

-- Admin table
CREATE TABLE IF NOT EXISTS tbladmin (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    AdminName VARCHAR(120) DEFAULT NULL,
    UserName VARCHAR(120) DEFAULT NULL,
    MobileNumber VARCHAR(25) DEFAULT NULL,
    Email VARCHAR(120) DEFAULT NULL,
    Password VARCHAR(120) DEFAULT NULL,
    AdminRegdate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UserType INT DEFAULT 1 COMMENT '0=Sub Admin, 1=Super Admin'
);

-- Teachers table
CREATE TABLE IF NOT EXISTS tblteachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fullName VARCHAR(255) NOT NULL,
    teacherEmail VARCHAR(255) NOT NULL,
    teacherMobile VARCHAR(25) NOT NULL,
    teacherSubject VARCHAR(255) NOT NULL,
    teacherPic VARCHAR(255) DEFAULT NULL,
    regDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    teacherId VARCHAR(50) UNIQUE NOT NULL
);

-- Classes table
CREATE TABLE IF NOT EXISTS tblclasses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacherId INT NOT NULL,
    className VARCHAR(255) NOT NULL,
    ageGroup VARCHAR(100) NOT NULL,
    classTiming VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    feacturePic VARCHAR(255) DEFAULT NULL,
    addedBy VARCHAR(120) DEFAULT NULL,
    regDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacherId) REFERENCES tblteachers(id) ON DELETE CASCADE
);

-- Enrollment table
CREATE TABLE IF NOT EXISTS tblenrollment (
    id INT PRIMARY KEY AUTO_INCREMENT,
    enrollmentNumber VARCHAR(50) UNIQUE NOT NULL,
    fatherName VARCHAR(255) NOT NULL,
    motherName VARCHAR(255) NOT NULL,
    parentmobNo VARCHAR(25) NOT NULL,
    parentEmail VARCHAR(255) NOT NULL,
    childName VARCHAR(255) NOT NULL,
    childAge VARCHAR(50) NOT NULL,
    enrollProgram VARCHAR(255) NOT NULL,
    message TEXT DEFAULT NULL,
    enrollStatus VARCHAR(50) DEFAULT NULL COMMENT 'Accepted/Rejected',
    enrollDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    adminRemark TEXT DEFAULT NULL,
    adminRemarkDate TIMESTAMP NULL DEFAULT NULL
);

-- Visitor table
CREATE TABLE IF NOT EXISTS tblvisitor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    gurdianName VARCHAR(255) NOT NULL,
    gurdianEmail VARCHAR(255) NOT NULL,
    childName VARCHAR(255) NOT NULL,
    childAge VARCHAR(50) NOT NULL,
    message TEXT DEFAULT NULL,
    visitTime VARCHAR(100) NOT NULL,
    visitDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visitStatus VARCHAR(50) DEFAULT 'Not Visited' COMMENT 'Visited/Not Visited'
);

-- Pages table for static content
CREATE TABLE IF NOT EXISTS tblpage (
    id INT PRIMARY KEY AUTO_INCREMENT,
    PageType VARCHAR(100) NOT NULL,
    PageTitle VARCHAR(255) NOT NULL,
    PageDescription TEXT NOT NULL,
    Email VARCHAR(255) DEFAULT NULL,
    MobileNumber VARCHAR(25) DEFAULT NULL,
    UpdationDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert default admin user (username: admin, password: admin123)
INSERT INTO tbladmin (AdminName, UserName, MobileNumber, Email, Password, UserType) VALUES
('Super Admin', 'admin', '1234567890', 'admin@preschool.com', '0192023a7bbd73250516f069df18b500', 1);

-- Insert sample page content
INSERT INTO tblpage (PageType, PageTitle, PageDescription, Email, MobileNumber) VALUES
('aboutus', 'About Us', 'Welcome to our preschool where we nurture young minds and create a foundation for lifelong learning.', 'info@preschool.com', '1234567890'),
('contactus', 'Contact Us', 'Get in touch with us for any inquiries about our preschool programs.', 'contact@preschool.com', '0987654321');

-- Insert sample teacher
INSERT INTO tblteachers (fullName, teacherEmail, teacherMobile, teacherSubject, teacherId) VALUES
('Sarah Johnson', 'sarah@preschool.com', '1111111111', 'Early Childhood Education', 'T001');

-- Insert sample class
INSERT INTO tblclasses (teacherId, className, ageGroup, classTiming, capacity, addedBy) VALUES
(1, 'Playgroup', '2-3 years', '9:00 AM - 12:00 PM', 15, 'admin');