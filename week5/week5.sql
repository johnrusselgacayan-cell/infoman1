-- Lab 5: Performance Task Using SQL 2
-- SELECT with Conditions

USE infoman1_vetclinic;


-- Task 1: Basic SELECT Statements

SELECT * FROM pet;

SELECT name, species
FROM pet;


-- Task 2: Filtering with Equality

SELECT name, species
FROM pet
WHERE species = 'Dog';


-- Task 3: Filtering with Relational Operators

SELECT name, species, age
FROM pet
WHERE age > 2;

SELECT appointment_id, appointment_date, reason_for_visit
FROM appointment
WHERE appointment_date > '2026-09-05';


-- Task 4: Working Query

SELECT name, species, age
FROM pet
WHERE species = 'Dog';


-- Task 4: Deliberate Mismatch

SELECT name, species, age
FROM pet
WHERE species = 'dog';