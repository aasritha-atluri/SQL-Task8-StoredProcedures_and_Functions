# Task 8 - Stored Procedures and Functions

This repository contains SQL examples for **Task 8** of the SQL Developer Internship.  
It demonstrates how to create and use **stored procedures** and **functions** in the Library Management System database.

## Prerequisite
Before running this script, please make sure you have already created the tables from **Task 1**.  
You can find it here: [Library-Management-Schema](https://github.com/aasritha-atluri/Library-Management-Schema) and also insert data from **SQL-Task 2**.


## Objective
Learn to create **reusable SQL blocks** that:
- Reduce code duplication  
- Accept parameters  
- Contain conditional logic or computations  


## Tools
- **MySQL Workbench**  
- **DB Browser for SQLite**  


## What is Covered

1. **Stored Procedure**
   - `GetBorrowedBooks(IN memberID INT)` → Lists books currently borrowed by a given member.

2. **Function**
   - `TotalBooksBorrowed(memberID INT)` → Returns total number of books borrowed by a member.


## Files
- **task8.sql** - Contains procedure and function definitions with example calls.
- **README.md** - Description.


## How to Run

1. Open your SQL tool (MySQL Workbench or DB Browser for SQLite).  
2. Make sure your **Library Management System** schema exists.  
3. Run `task8.sql` to create the procedure and function.  
4. Execute example calls:

```sql
-- Stored procedure
CALL GetBorrowedBooks(1);

-- Function
SELECT TotalBooksBorrowed(1) AS total_books;
