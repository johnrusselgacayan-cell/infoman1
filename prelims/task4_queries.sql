USE toolshare_prelim;

-- Query 1: Tools in the Power Tools category
SELECT name, category
FROM Tool
WHERE category = 'Power Tools';

-- Query 2: Members who joined after January 1, 2025
SELECT member_id, name, membership_start_date
FROM Member
WHERE membership_start_date > '2025-01-01';-- Query 2: Members who joined after January 1, 2025
SELECT member_id, name, membership_start_date
FROM Member
WHERE membership_start_date > '2025-01-01';

-- Query 3: Borrowing records currently on loan
SELECT member_id, tool_id, borrow_date, return_date
FROM Borrowing
WHERE return_date IS NULL;

-- Query 4: Borrowing records for Maria Santos (member_id = 1)
SELECT member_id, tool_id, borrow_date, return_date
FROM Borrowing
WHERE member_id = 1;

-- Query 5: Tools purchased before January 1, 2024
SELECT name, purchase_date
FROM Tool
WHERE purchase_date < '2024-01-01';