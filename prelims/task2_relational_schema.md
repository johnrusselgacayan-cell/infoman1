# ToolShare — Task 2 Relational Schema

Member(<u>member_id</u>, name, phone, membership_start_date)

StorageLocation(<u>location_code</u>, description)

Tool(<u>tool_id</u>, name, category, purchase_date, location_code [FK])

Certification(<u>certification_id</u>, name)

Borrowing(<u>member_id</u> [FK], <u>tool_id</u> [FK], <u>borrow_date</u>, return_date)

MemberCertification(<u>member_id</u> [FK], <u>certification_id</u> [FK], completion_date)

ToolCertification(<u>tool_id</u> [FK], <u>certification_id</u> [FK])

## Primary Keys

- Member: member_id
- StorageLocation: location_code
- Tool: tool_id
- Certification: certification_id
- Borrowing: (member_id, tool_id, borrow_date)
- MemberCertification: (member_id, certification_id)
- ToolCertification: (tool_id, certification_id)

## Foreign Keys

- Tool.location_code → StorageLocation.location_code
- Borrowing.member_id → Member.member_id
- Borrowing.tool_id → Tool.tool_id
- MemberCertification.member_id → Member.member_id
- MemberCertification.certification_id → Certification.certification_id
- ToolCertification.tool_id → Tool.tool_id
- ToolCertification.certification_id → Certification.certification_id
