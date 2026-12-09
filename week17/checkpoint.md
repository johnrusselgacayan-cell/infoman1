# Week 17 Checkpoint

## Completed
- Reviewed seven-table schema release created.
- Synthetic seed data prepared.
- Reporting view release created with a dedicated view owner.
- Restricted reporting account configured.
- Data-only backup exported from the synthetic source.
- Empty restore target created separately.
- Schema and backup data restored successfully.
- Seven tables and twenty-one rows verified.
- Seven foreign keys verified.
- Zero invalid references found.
- Reporting view returned three expected rows.
- View DEFINER and UTF-8 metadata verified.
- Restore report, setup guide, execution order, lecture notes, and UAT record created.

## Pending
- Inspect the complete backup export for prohibited statements and confirm it contains only intended project data.
- Verify the runtime application account and application connection against the restored database.
- Execute the five application UAT scenarios, including rollback behavior.
- Review all Week 17 files for consistency and credential safety.
- Commit and push the Week 17 deliverables.

## Scope and safety
The rehearsal used a synthetic source and a separate restore target. Existing working databases were not overwritten. Application UAT is not claimed as complete.
