# Week 17 Restore Verification

## Restore target
toolshare_week17_restore_test

## Results
- Schema: 7 base tables successfully restored.
- Data: 21 rows successfully restored.
- Foreign keys: 7 verified.
- Invalid foreign-key references: 0.
- Reporting view: v_borrowing_report created and queried successfully.
- Reporting rows: 3.
- View DEFINER: toolshare_view_owner_w17@localhost.
- View character set: utf8mb4.
- Reporting account: capstone_report_w17@localhost.
- Reporting account access: SELECT on v_borrowing_report only.

## Scope
The rehearsal used a synthetic source database and a separate empty restore target. Existing project databases were not overwritten.
