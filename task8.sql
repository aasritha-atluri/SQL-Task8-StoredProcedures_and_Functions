-- Task 8: Stored Procedures and Functions in Library Management System

-- Make sure you are have created the tables from of Library Management System and are using your database
USE librarydb;

-- Stored Procedure: GetBorrowedBooks
-- Lists books currently borrowed by a member

-- Drop procedure if it exists
DROP PROCEDURE IF EXISTS GetBorrowedBooks;

-- Create procedure
DELIMITER //
CREATE PROCEDURE GetBorrowedBooks(IN memberID INT)
BEGIN
    SELECT b.book_id, b.title, t.loan_date, t.due_date
    FROM TransactionRecord t
    JOIN Book b ON t.book_id = b.book_id
    WHERE t.member_id = memberID AND t.status = 'Loaned';
END //
DELIMITER ;

-- Example usage:
CALL GetBorrowedBooks(1);

-- Function: TotalBooksBorrowed
-- Returns total number of books borrowed by a member

-- Drop function if it exists
DROP FUNCTION IF EXISTS TotalBooksBorrowed;

-- Create function
DELIMITER //
CREATE FUNCTION TotalBooksBorrowed(memberID INT) RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM TransactionRecord
    WHERE member_id = memberID;
    
    RETURN total;
END //
DELIMITER ;

-- Example usage:
SELECT TotalBooksBorrowed(1) AS total_books;
