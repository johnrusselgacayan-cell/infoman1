-- ToolShare Week 17
-- Access-control template
--
-- Before execution:
-- Replace toolshare_week17_restore_test in every GRANT statement
-- with the intended project database name.
-- Replace password placeholders with strong secrets.
-- Never commit real passwords or credentials.

-- PHASE A: Run before release/views.sql
-- Dedicated account that owns the reporting view.

CREATE USER IF NOT EXISTS
    'toolshare_view_owner_w17'@'localhost'
    IDENTIFIED BY 'REPLACE_WITH_SECURE_SECRET';

GRANT SELECT ON toolshare_week17_restore_test.borrowing
    TO 'toolshare_view_owner_w17'@'localhost';

GRANT SELECT ON toolshare_week17_restore_test.member
    TO 'toolshare_view_owner_w17'@'localhost';

GRANT SELECT ON toolshare_week17_restore_test.tool
    TO 'toolshare_view_owner_w17'@'localhost';

-- Create the view using release/views.sql after Phase A.

-- PHASE B: Run only after the reporting view exists.
-- Restricted reporting account.

CREATE USER IF NOT EXISTS
    'capstone_report_w17'@'localhost'
    IDENTIFIED BY 'REPLACE_WITH_SECURE_SECRET';

GRANT SELECT ON toolshare_week17_restore_test.v_borrowing_report
    TO 'capstone_report_w17'@'localhost';

-- Neither account receives global privileges or database administration.
