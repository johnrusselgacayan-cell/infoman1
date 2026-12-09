# ToolShare Week 17 Setup Guide

## Requirements
- MySQL Server compatible with the reviewed SQL files.
- MySQL command-line client.
- A clean project database.
- The reviewed Week 17 release files.

## Fresh database setup

Create a database:

    CREATE DATABASE toolshare_week17 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

Import the schema:

    mysql -u root -p -D toolshare_week17 < schema.sql

Import the synthetic seed data:

    mysql -u root -p -D toolshare_week17 < seed.sql

## Access-control setup

1. Open release/access_control.sql.
2. Replace the database-name placeholder in GRANT statements with the intended project database.
3. Replace password placeholders locally with strong secrets. Never commit actual credentials.
4. Execute Phase A to provision the dedicated view-owner account and its limited SELECT permissions.
5. Import release/views.sql using a UTF-8 connection:

    mysql --default-character-set=utf8mb4 -u root -p -D toolshare_week17 < views.sql

6. Execute Phase B to provision the restricted reporting account.

The view-owner account requires SELECT on borrowing, member, and tool. The reporting account should receive SELECT on the reporting view only.

## Backup restoration

1. Create a new, empty restore database.
2. Import release/schema.sql.
3. Import the reviewed data-only backup into that database.
4. Grant the view-owner account SELECT on the three required tables in the restore database.
5. Import release/views.sql using a UTF-8 connection.
6. Verify row counts, foreign keys, view output, and account grants.

Do not restore over the original working database.

## Application configuration

Configure the application to use the intended project database and a restricted runtime account. Keep credentials outside version control. Do not use root for normal application access.

## Verification

Check:
- All seven base tables exist.
- Expected seed or restored row counts match.
- Foreign keys are present and valid.
- v_borrowing_report returns the expected records.
- Runtime and reporting accounts have only their required permissions.

## Security notes

- Never commit passwords, generated secrets, or private credentials.
- Do not grant backup or database-administration privileges to the application account.
- Use a dedicated view owner instead of root as the view DEFINER.
