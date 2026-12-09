# Week 17 Lecture Notes

## F5: Reproducible Database Release and Handoff

A reproducible database release is a reviewed set of SQL files and instructions that allows another developer to recreate or restore a database consistently.

## Release components
- Schema: defines tables, columns, keys, and relationships.
- Seed data: provides fictional demonstration records.
- Views: provides reusable reporting queries.
- Access control: provisions accounts with limited permissions.
- Execution order: documents the correct sequence for setup.
- Setup guide: explains installation and configuration.
- Restore report: records backup and restoration verification.

## Backup and restore
A backup should contain only the intended project data and objects. A restore rehearsal should use a separate empty database so the working database is protected.

## Database security
Use separate accounts for application access, reporting, and view ownership. Grant only the permissions each account requires. Never store passwords in source control or use root as the normal application account.

## Verification
Verify table counts, sample records, foreign keys, report results, account permissions, and application workflows.

## Handoff
A complete handoff includes reviewed SQL files, setup instructions, restore evidence, known limitations, and UAT results.
