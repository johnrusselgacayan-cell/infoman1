-- ToolShare Week 17
-- Reporting view
--
-- Provision the dedicated view-owner account before executing this file.
-- Replace the DEFINER account below only with the authorized
-- dedicated view-owner account. Never use root.
--
-- The report account should receive SELECT on this view only.

CREATE OR REPLACE
ALGORITHM = UNDEFINED
DEFINER = 'toolshare_view_owner_w17'@'localhost'
SQL SECURITY DEFINER
VIEW v_borrowing_report AS
SELECT
    b.member_id,
    m.name AS member_name,
    b.tool_id,
    t.name AS tool_name,
    b.borrow_date,
    b.return_date,
    CASE
        WHEN b.return_date IS NULL THEN 'Borrowed'
        ELSE 'Returned'
    END AS borrowing_status
FROM borrowing AS b
INNER JOIN member AS m
    ON b.member_id = m.member_id
INNER JOIN tool AS t
    ON b.tool_id = t.tool_id;
