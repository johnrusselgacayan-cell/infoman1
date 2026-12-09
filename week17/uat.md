# Week 17 User Acceptance Testing

## Test environment
Database: toolshare_week17_restore_test
Application testing: Pending

| Scenario | Expected result | Status |
|---|---|---|
| Create and read a record | A valid record can be created and retrieved | Pending application test |
| Update a record | Changes are saved and displayed correctly | Pending application test |
| Delete policy | Deletion follows the defined relationship and restriction rules | Pending application test |
| Reporting | Borrowing report displays correct member, tool, and status information | Database view verified; application test pending |
| Atomic workflow | Related operations succeed together or roll back together on failure | Pending application test |

## Database verification evidence
- Seven base tables restored.
- Twenty-one rows restored.
- Seven foreign keys verified.
- Zero invalid references found.
- Reporting view returned three expected rows.
- Dedicated view-owner and reporting account grants inspected.

## UAT conclusion
The database restoration and reporting checks passed. Full application UAT is not yet complete. Do not mark pending application scenarios as passed until they are executed against the restored database.
