# Lab 5: Performance Task Using SQL 2 (SELECT with Conditions)

## Task 1 — Basic SELECT Statements

The first query returned all columns and all rows from the `pet` table.

```sql
SELECT * FROM pet;
```

The second query returned only the `name` and `species` columns.

```sql
SELECT name, species
FROM pet;
```

Both queries ran successfully and produced the expected results.

---

## Task 2 — Filtering with Equality

The following query was used to display only pets whose species is Dog:

```sql
SELECT name, species
FROM pet
WHERE species = 'Dog';
```

The query returned only the pets with the species value `Dog`. The string value was enclosed in single quotes.

---

## Task 3 — Filtering with Relational Operators

### Query 1 — Filter pets by age

```sql
SELECT name, species, age
FROM pet
WHERE age > 2;
```

This query returned pets whose age is greater than 2.

### Query 2 — Filter appointments by date

```sql
SELECT appointment_id, appointment_date, reason_for_visit
FROM appointment
WHERE appointment_date > '2026-09-05';
```

This query returned appointments with dates later than September 5, 2026.

Both queries used the `>` relational operator correctly.

---

## Task 4 — Combine and Debug

### Working Query

```sql
SELECT name, species, age
FROM pet
WHERE species = 'Dog';
```

The working query returned the expected dog records.

### Modified Query

The mismatch was introduced by changing the string value from `Dog` to `dog`.

```sql
SELECT name, species, age
FROM pet
WHERE species = 'dog';
```

The modified query also returned the same dog records and did not produce an error.

The difference was caused by MySQL's case-insensitive text comparison for the column. Therefore, `Dog` and `dog` were treated as equivalent in this query.

The working and modified query results were compared to diagnose the behavior.

---

## Task 5 — Reflection

SELECT statements can be safely executed to explore the database, because they will only get or display the data. They cannot make any changes to the database, unlike Data Definition Language (DDL) statements such as CREATE, ALTER, and DROP, which modify the database structure. In turn, Data Manipulation Language (DML) statements such as INSERT, UPDATE, and DELETE modify database records and should be used carefully.

For task 4, I first used the working query with species ‘Dog’. It displayed the relevant records. Then, I introduced the discrepancy by altering the value to ‘dog’. The query displayed the same results as the initial query. It is because the MySQL text comparison is case-insensitive by default.

I diagnosed the discrepancy by observing the results of both queries. As there were no errors and the records were identical, I concluded that the altered query would produce the same result as the working one.