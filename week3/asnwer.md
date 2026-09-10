# Lab: Logical ERD Modeling 2
## Logical ERD to Relational Schema

## Task 1 — Classify Attributes and Identify Weak Entities

### Pet Owner

* `owner_id` – Simple attribute and primary key.
* `full_name` – Composite attribute because it consists of `first_name` and `last_name`.
* `phone_number` – Simple attribute.

### Pet

* `pet_id` – Simple attribute and primary key.
* `name` – Simple attribute.
* `species` – Simple attribute.
* `age` – Simple attribute. It is not derived because the scenario directly provides the pet's age.

### Veterinarian

* `vet_id` – Simple attribute and primary key.
* `full_name` – Simple attribute.
* `specialization` – Simple attribute.

### Appointment

* `appointment_id` – Simple attribute and primary key.
* `appointment_date` – Simple attribute.
* `reason_for_visit` – Simple attribute.

### Vaccination Record

* `vaccine_name` – Partial-key attribute.
* `vaccination_date` – Partial-key attribute.

### Weak Entity

Vaccination Record should be modeled as a weak entity because it cannot be uniquely identified on its own and only makes sense in relation to the specific Pet it belongs to. It depends on the Pet for its identification. The `pet_id` from Pet combined with `vaccine_name` and `vaccination_date` can identify a vaccination record.

There is no separate multivalued attribute in the scenario because the vaccination history is better represented as a weak entity with its own attributes.

---

## Task 2 — Specify Cardinality & Participation

### Owner–Pet Relationship

* **Owner:** 0..N — Optional participation. A pet owner may have zero, one, or many pets.
* **Pet:** 1..1 — Mandatory participation. Every pet must belong to exactly one owner.

**Business rule:** “A pet owner is not required to have any pets on file at a given time, but every pet must belong to exactly one owner.”

### Pet–Appointment Relationship

* **Pet:** 0..N — Optional participation. A pet may have zero, one, or many appointments.
* **Appointment:** 1..1 — Mandatory participation. Every appointment must specify exactly one pet.

**Business rule:** “Every appointment record tracks an appointment ID, appointment date, and reason for visit, and it must specify exactly one veterinarian and exactly one pet.”

### Veterinarian–Appointment Relationship

* **Veterinarian:** 0..N — Optional participation. A veterinarian can conduct zero, one, or many appointments.
* **Appointment:** 1..1 — Mandatory participation. Every appointment must specify exactly one veterinarian.

**Business rule:** “A veterinarian, identified by a vet ID, full name, and specialization, can conduct multiple appointments over time or none at all.”

### Pet–Vaccination Record Relationship

* **Pet:** 0..N — Optional participation. A pet may have zero, one, or several vaccination records.
* **Vaccination Record:** 1..1 — Mandatory participation. Each vaccination record must belong to a specific pet.

**Business rule:** “A pet may have zero, one, or several vaccination records, and each vaccination record only makes sense in relation to the specific pet it belongs to.”

---

## Task 3 — Build the Logical ERD

The logical ERD contains the following entities:

1. `PET_OWNER`
2. `PET`
3. `VETERINARIAN`
4. `APPOINTMENT`
5. `VACCINATION_RECORD`

The `VACCINATION_RECORD` is modeled as a weak entity because it depends on `PET` for identification.

The relationships in the ERD are:

* `PET_OWNER` to `PET` = 0..N to 1..1
* `PET` to `APPOINTMENT` = 0..N to 1..1
* `VETERINARIAN` to `APPOINTMENT` = 0..N to 1..1
* `PET` to `VACCINATION_RECORD` = 0..N to 1..1

The ERD diagram is exported as `erd_diagram.png`.

---

## Task 4 — Translate to Relational Schema Notation

### PET_OWNER

PET_OWNER(<u>owner_id</u>, first_name, last_name, phone_number)

### PET

PET(<u>pet_id</u>, name, species, age, owner_id*)

*`owner_id` references `pet_owner(owner_id)`.

### VETERINARIAN

VETERINARIAN(<u>vet_id</u>, full_name, specialization)

### APPOINTMENT

APPOINTMENT(<u>appointment_id</u>, appointment_date, reason_for_visit, pet_id*, vet_id*)

*`pet_id` references `pet(pet_id)`.

*`vet_id` references `veterinarian(vet_id)`.

### VACCINATION_RECORD

VACCINATION_RECORD(<u>pet_id</u>, <u>vaccine_name</u>, <u>vaccination_date</u>)

*`pet_id` is both a primary key component and a foreign key that references `pet(pet_id)`.

The combined key of `pet_id`, `vaccine_name`, and `vaccination_date` uniquely identifies each vaccination record.

---

## Task 5 — Key Justification & Schema Validation

### Key Justification

#### PET_OWNER

`owner_id` is used as a natural primary key because the scenario explicitly states that each pet owner is identified by an owner ID. It is already provided as a unique identifier for the owner, so there is no need to create another surrogate key.

#### PET

`pet_id` is used as a natural primary key because the scenario explicitly states that each pet has a pet ID. This provides a direct identifier for each pet and is also used as the foreign key in related tables.

#### APPOINTMENT

`appointment_id` is used as a natural primary key because the scenario explicitly states that every appointment record has an appointment ID. This makes it appropriate for uniquely identifying each appointment.

#### VACCINATION_RECORD

The vaccination record does not have its own independent identifier. Therefore, it uses a composite primary key consisting of `pet_id`, `vaccine_name`, and `vaccination_date`. The `pet_id` identifies the specific pet, while the vaccine name and vaccination date identify the vaccination record within that pet's history.

### Schema Validation

The final schema was reviewed against each requirement in the scenario.

1. **Pet owners are identified by an owner ID, full name, and phone number.**  
   Represented by `PET_OWNER` with `owner_id`, `first_name`, `last_name`, and `phone_number`.

2. **The owner's full name consists of first name and last name.**  
   Represented by the separate `first_name` and `last_name` attributes in `PET_OWNER`.

3. **A pet owner is not required to have any pets.**  
   Represented by the optional 0..N participation of `PET_OWNER` in the Owner–Pet relationship.

4. **Every pet must belong to exactly one owner.**  
   Represented by the mandatory 1..1 relationship and the `owner_id` foreign key in `PET`.

5. **A pet has a pet ID, name, species, and age.**  
   Represented by `PET` with `pet_id`, `name`, `species`, and `age`.

6. **Every appointment has an appointment ID, appointment date, and reason for visit.**  
   Represented by `APPOINTMENT` with `appointment_id`, `appointment_date`, and `reason_for_visit`.

7. **Every appointment must specify exactly one veterinarian.**  
   Represented by the mandatory 1..1 relationship and the `vet_id` foreign key in `APPOINTMENT`.

8. **Every appointment must specify exactly one pet.**  
   Represented by the mandatory 1..1 relationship and the `pet_id` foreign key in `APPOINTMENT`.

9. **A veterinarian can conduct multiple appointments or none.**  
   Represented by the 0..N optional participation of `VETERINARIAN` in the Veterinarian–Appointment relationship.

10. **Each veterinarian has a vet ID, full name, and specialization.**  
    Represented by `VETERINARIAN` with `vet_id`, `full_name`, and `specialization`.

11. **A pet may have zero, one, or several vaccination records.**  
    Represented by the 0..N optional participation of `PET` in the Pet–Vaccination Record relationship.

12. **Each vaccination record belongs to a specific pet and cannot be identified independently.**  
    Represented by `VACCINATION_RECORD` as a weak entity with `pet_id` as part of its composite primary key and as a foreign key to `PET`.

13. **Each vaccination record contains a vaccine name and vaccination date.**  
    Represented by `vaccine_name` and `vaccination_date` in `VACCINATION_RECORD`.

Overall, the final logical ERD and relational schema represent all entities, attributes, relationships, cardinalities, participation constraints, primary keys, foreign keys, and the weak entity requirement stated in the scenario.