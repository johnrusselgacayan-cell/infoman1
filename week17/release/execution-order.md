# Week 17 Release Execution Order

Use a dedicated project database. Never import into an existing working database.

1. Create an empty project database using utf8mb4.
2. Import release/schema.sql.
3. Import release/seed.sql when creating a fresh demonstration database.
4. Configure the dedicated view-owner account using release/access_control.sql Phase A.
5. Import release/views.sql using a UTF-8 MySQL client connection.
6. Configure the restricted reporting account using Phase B.
7. Run the verification queries.
8. Configure the application to use the intended database and restricted application account.

For a backup restoration rehearsal, restore the reviewed schema first, then import the data-only backup instead of seed.sql.
