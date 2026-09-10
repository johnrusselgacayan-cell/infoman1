-- Lab 4: Performance Task Using SQL 1
-- Veterinary Clinic Database

-- Task 1: Create Database

CREATE DATABASE IF NOT EXISTS infoman1_vetclinic;

USE infoman1_vetclinic;


-- Task 2: Create Core Tables

CREATE TABLE owner (
    owner_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(20) NOT NULL
);

CREATE TABLE pet (
    pet_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    species VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    owner_id INT NOT NULL,
    FOREIGN KEY (owner_id) REFERENCES owner(owner_id)
);

CREATE TABLE veterinarian (
    vet_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);


-- Task 3: Create Relationship Tables

CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    reason_for_visit VARCHAR(255) NOT NULL,
    pet_id INT NOT NULL,
    vet_id INT NOT NULL,
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id),
    FOREIGN KEY (vet_id) REFERENCES veterinarian(vet_id)
);

CREATE TABLE vaccination_record (
    pet_id INT NOT NULL,
    vaccine_name VARCHAR(100) NOT NULL,
    vaccination_date DATE NOT NULL,
    PRIMARY KEY (pet_id, vaccine_name, vaccination_date),
    FOREIGN KEY (pet_id) REFERENCES pet(pet_id)
);


-- Task 4: Verify the Schema

SHOW TABLES;

DESCRIBE owner;

DESCRIBE pet;

DESCRIBE veterinarian;

DESCRIBE appointment;

DESCRIBE vaccination_record;


-- Task 5: Deliberate Mistake

CREATE TABLE owner_mistake (
    owner_id INT PRIMARY KEY,
    phone_number INT NOT NULL
);

DESCRIBE owner_mistake;


-- Task 5: Correct the Mistake

ALTER TABLE owner_mistake
MODIFY phone_number VARCHAR(20) NOT NULL;

DESCRIBE owner_mistake;


-- Remove the practice table after testing

DROP TABLE owner_mistake;


-- Final Verification

SHOW TABLES;