-- INFOMAN1 Prelim Lab Exam
-- Task 3: MySQL DDL Implementation
-- Database: toolshare_prelim

CREATE DATABASE IF NOT EXISTS toolshare_prelim;
USE toolshare_prelim;

CREATE TABLE Member (
    member_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    membership_start_date DATE NOT NULL
);

CREATE TABLE StorageLocation (
    location_code VARCHAR(20) PRIMARY KEY,
    description VARCHAR(150) NOT NULL
);

CREATE TABLE Tool (
    tool_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    purchase_date DATE NOT NULL,
    location_code VARCHAR(20) NOT NULL,
    CONSTRAINT fk_tool_location
        FOREIGN KEY (location_code)
        REFERENCES StorageLocation(location_code)
);

CREATE TABLE Certification (
    certification_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Borrowing (
    member_id INT NOT NULL,
    tool_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE NULL,
    PRIMARY KEY (member_id, tool_id, borrow_date),
    CONSTRAINT fk_borrowing_member
        FOREIGN KEY (member_id)
        REFERENCES Member(member_id),
    CONSTRAINT fk_borrowing_tool
        FOREIGN KEY (tool_id)
        REFERENCES Tool(tool_id)
);

CREATE TABLE MemberCertification (
    member_id INT NOT NULL,
    certification_id INT NOT NULL,
    completion_date DATE NOT NULL,
    PRIMARY KEY (member_id, certification_id),
    CONSTRAINT fk_member_cert_member
        FOREIGN KEY (member_id)
        REFERENCES Member(member_id),
    CONSTRAINT fk_member_cert_certification
        FOREIGN KEY (certification_id)
        REFERENCES Certification(certification_id)
);

CREATE TABLE ToolCertification (
    tool_id INT NOT NULL,
    certification_id INT NOT NULL,
    PRIMARY KEY (tool_id, certification_id),
    CONSTRAINT fk_tool_cert_tool
        FOREIGN KEY (tool_id)
        REFERENCES Tool(tool_id),
    CONSTRAINT fk_tool_cert_certification
        FOREIGN KEY (certification_id)
        REFERENCES Certification(certification_id)
);

-- Verification
SHOW TABLES;
DESCRIBE Member;
DESCRIBE StorageLocation;
DESCRIBE Tool;
DESCRIBE Certification;
DESCRIBE Borrowing;
DESCRIBE MemberCertification;
DESCRIBE ToolCertification;

-- Data type justifications:
-- DATE is used for calendar dates.
-- VARCHAR is used for variable-length text and phone values.
-- INT is used for numeric identifiers.
