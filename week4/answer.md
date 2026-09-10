# Lab 4: Performance Task Using SQL 1 (DDL & Table Creation)

## Task 1 — Create the Database

The database `infoman1_vetclinic` was successfully created using MySQL DDL.

Commands used:

```sql
CREATE DATABASE infoman1_vetclinic;
SHOW DATABASES;
```

The `SHOW DATABASES;` command confirmed that `infoman1_vetclinic` exists.

---

## Task 2 — Create the Core Tables

Three core tables were successfully created:

- `owner`
- `pet`
- `veterinarian`

### Owner

| Column | Data Type | Constraint |
|---|---|---|
| owner_id | INT | Primary Key, NOT NULL |
| first_name | VARCHAR(50) | NOT NULL |
| last_name | VARCHAR(50) | NOT NULL |
| phone_number | VARCHAR(20) | NOT NULL |

### Pet

| Column | Data Type | Constraint |
|---|---|---|
| pet_id | INT | Primary Key, NOT NULL |
| name | VARCHAR(50) | NOT NULL |
| species | VARCHAR(50) | NOT NULL |
| age | INT | NOT NULL |
| owner_id | INT | Foreign Key, NOT NULL |

The `owner_id` column references `owner(owner_id)`.

### Veterinarian

| Column | Data Type | Constraint |
|---|---|---|
| vet_id | INT | Primary Key, NOT NULL |
| full_name | VARCHAR(100) | NOT NULL |
| specialization | VARCHAR(100) | NOT NULL |

All three core tables were successfully created with appropriate primary keys and data types.

---

## Task 3 — Create the Relationship Tables

Two relationship tables were successfully created:

- `appointment`
- `vaccination_record`

### Appointment

The `appointment` table contains:

- `appointment_id` as the primary key
- `appointment_date`
- `reason_for_visit`
- `pet_id` as a foreign key referencing `pet(pet_id)`
- `vet_id` as a foreign key referencing `veterinarian(vet_id)`

The foreign keys enforce the relationships between appointments, pets, and veterinarians.

### Vaccination Record

The `vaccination_record` table represents the weak entity from Week 3.

Its composite primary key consists of:

- `pet_id`
- `vaccine_name`
- `vaccination_date`

The `pet_id` column is also a foreign key referencing `pet(pet_id)`.

The two relationship tables were successfully created with the required foreign key constraints.

---

## Task 4 — Verify the Schema

The `SHOW TABLES;` command confirmed that all five required tables exist:

- `appointment`
- `owner`
- `pet`
- `vaccination_record`
- `veterinarian`

The `DESCRIBE` command was used to verify each table.

The following were checked:

- Column names
- Data types
- Primary keys
- Foreign keys
- NOT NULL constraints

The actual database structure matches the intended relational schema from Week 3. No structural mismatches were found after verification.

One initial `DESCRIBE veterinarian;` command returned an error because the table had not yet been created at that moment. After the table was created, `DESCRIBE veterinarian;` was successfully executed and showed the correct structure.

---

## Task 5 — Fix a Deliberate Mistake

A deliberate mistake was created using a separate practice table named `owner_mistake`.

The `phone_number` column was intentionally given the inappropriate `INT` data type.

The mistake was confirmed using:

```sql
DESCRIBE owner_mistake;
```

The output showed that `phone_number` was defined as `INT`.

The column was corrected using:

```sql
ALTER TABLE owner_mistake
MODIFY phone_number VARCHAR(20) NOT NULL;
```

After running `DESCRIBE owner_mistake;` again, the `phone_number` column was correctly shown as `VARCHAR(20)`.

`VARCHAR(20)` is more appropriate for phone numbers because phone numbers are identifiers rather than values used for mathematical calculations. They may also contain leading zeros or other characters.

After completing the test, the practice table was removed using:

```sql
DROP TABLE owner_mistake;
```

The final `SHOW TABLES;` confirmed that only the five required veterinary clinic tables remained.