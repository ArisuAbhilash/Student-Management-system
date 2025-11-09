# Student Management System (MySQL)

This repository contains a simple **Student Management System** built for **MySQL**.
It includes table creation scripts, sample data, useful queries, stored procedures,
functions, triggers, an ER diagram, and a project report.

**Author:** Abhilash Maurya
**Generated on:** 2025-11-09

## Structure

```
student-management-system-sql/
│
├── README.md
├── database/
│   ├── create_tables.sql
│   ├── insert_data.sql
│   ├── queries.sql
│   ├── procedures.sql
│   ├── functions.sql
│   ├── triggers.sql
│
└── report/
    ├── Project_Report.pdf
    └── ER_Diagram.png
```

## How to use

1. Open MySQL Workbench or any MySQL client and connect to your database.
2. Create a database/schema:
```sql
CREATE DATABASE student_mgmt;
USE student_mgmt;
```
3. Execute the scripts in the `database/` folder in this order:
   - `create_tables.sql`
   - `insert_data.sql`
   - `procedures.sql`
   - `functions.sql`
   - `triggers.sql`
4. Run queries from `queries.sql` to test.

## Notes
- Scripts are written for MySQL (8.x).
- Stored routines use `DELIMITER` syntax.
- If your server has `STRICT` or foreign key checks, adjust data accordingly.
