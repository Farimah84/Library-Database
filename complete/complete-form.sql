-- Complete Library Database (MySQL Version)
-- ============================================================

CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Authors;
DROP TABLE IF EXISTS Members;

-- ============================================================
-- Tables
-- ============================================================

CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(50)
);

CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    BirthYear INT,
    Country VARCHAR(30)
);

CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    AuthorID INT NOT NULL,
    Publisher VARCHAR(50),
    Category VARCHAR(30),
    AvailableCopies INT DEFAULT 1,
    CONSTRAINT fk_books_authors
        FOREIGN KEY (AuthorID)
        REFERENCES Authors(AuthorID)
        ON DELETE CASCADE
);

CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    Status VARCHAR(20) DEFAULT 'Borrowed',

    CONSTRAINT fk_loans_members
        FOREIGN KEY (MemberID)
        REFERENCES Members(MemberID)
        ON DELETE CASCADE,

    CONSTRAINT fk_loans_books
        FOREIGN KEY (BookID)
        REFERENCES Books(BookID)
        ON DELETE CASCADE
);

-- ============================================================
-- Insert Data
-- ============================================================

INSERT INTO Members (FirstName, LastName, Email) VALUES
('Farimah', 'Nourpanah', 'farimah.nourpanah@email.com'),
('Mahshad', 'Salehi', 'mahshad.salehi@email.com'),
('Babak', 'Matin Azad', 'babak.matin@email.com'),
('Shabnam', 'Shapoury', 'shabnam.shapoury@email.com'),
('Artin', 'Panahi', 'artin.panahi@email.com'),
('Reza', 'Mohammadi', 'reza.mohammadi@email.com'),
('Bita', 'Ahmadi', 'bita.ahmadi@email.com');

INSERT INTO Authors (FirstName, LastName, BirthYear, Country) VALUES
('George', 'Orwell', 1903, 'England'),
('Virginia', 'Woolf', 1882, 'England'),
('Forough', 'Farrokhzad', 1934, 'Iran'),
('Bahram', 'Beizai', 1938, 'Iran'),
('Samad', 'Behrangi', 1939, 'Iran'),
('Hafez', 'Shirazi', 1315, 'Iran'),
('Franz', 'Kafka', 1883, 'Czech Republic');

INSERT INTO Books (Title, AuthorID, Publisher, Category, AvailableCopies) VALUES
('1984', 1, 'Niloufar Publishing', 'Political', 3),
('Animal Farm', 1, 'Mahi Publishing', 'Political', 2),
('A Room of Ones Own', 2, 'Niloufar Publishing', 'Feminism', 2),
('The Complete Poems of Forough', 3, 'Negah Publishing', 'Poetical', 4),
('Siavash-Khani', 4, 'Roushan-Fekran Publishing', 'Dramatic Literature', 1),
('Little Black Fish', 5, 'Nazar Publishing', 'Narrative Fiction', 3),
('Divan-e Hafez', 6, 'Nazar Publishing', 'Poetical', 5),
('The Metamorphosis', 7, 'Mahi Publishing', 'Fiction', 2),
('Persepolis', 4, 'Niloufar Publishing', 'Graphic Novel', 1),
('The Trial', 7, 'Niloufar Publishing', 'Fiction', 0);

INSERT INTO Loans (MemberID, BookID, LoanDate, ReturnDate, Status) VALUES
(1, 1, '2024-06-01', '2024-06-14', 'Returned'),
(2, 3, '2024-06-05', '2024-06-18', 'Returned'),
(3, 4, '2024-06-10', '2024-06-23', 'Returned'),
(1, 5, '2024-06-15', NULL, 'Borrowed'),
(4, 1, '2024-06-20', NULL, 'Overdue'),
(5, 6, '2024-06-25', '2024-07-05', 'Returned'),
(2, 7, '2024-07-01', NULL, 'Borrowed'),
(6, 8, '2024-07-05', NULL, 'Borrowed'),
(7, 9, '2024-07-10', NULL, 'Overdue'),
(3, 10, '2024-07-12', NULL, 'Borrowed'),
(4, 2, '2024-07-15', '2024-07-22', 'Returned');

-- ============================================================
-- Queries
-- ============================================================

SELECT * FROM Members;
SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Loans;

-- 1. SELECT WHERE LIKE
SELECT * 
FROM Members 
WHERE FirstName LIKE 'F%';

-- 2. BETWEEN
SELECT Title, AvailableCopies 
FROM Books 
WHERE AvailableCopies BETWEEN 2 AND 4;

-- 3. IN
SELECT Title, Category 
FROM Books 
WHERE Category IN ('Political', 'Feminism');

-- 4. DISTINCT
SELECT DISTINCT Category 
FROM Books;

-- 5. ORDER BY
SELECT FirstName, LastName 
FROM Members 
ORDER BY LastName DESC;

-- 6. CROSS JOIN
SELECT Members.FirstName, Books.Title 
FROM Members
CROSS JOIN Books;

-- 7. JOIN
SELECT 
    Books.Title,
    CONCAT(Authors.FirstName, ' ', Authors.LastName) AS AuthorName
FROM Books
JOIN Authors 
ON Books.AuthorID = Authors.AuthorID;

-- 8. JOIN with three tables
SELECT 
    Loans.LoanID,
    CONCAT(Members.FirstName, ' ', Members.LastName) AS MemberName,
    Books.Title AS BookTitle,
    Loans.LoanDate,
    Loans.Status
FROM Loans
JOIN Members 
ON Loans.MemberID = Members.MemberID
JOIN Books 
ON Loans.BookID = Books.BookID;

-- 9. UNION
SELECT Title 
FROM Books 
WHERE AuthorID = 1

UNION

SELECT Title 
FROM Books 
WHERE AvailableCopies > 2;

-- 10. INTERSECT (MySQL Alternative)
SELECT Title
FROM Books
WHERE AuthorID = 1
AND Title IN (
    SELECT Title
    FROM Books
    WHERE AvailableCopies > 2
);

-- 11. EXCEPT (MySQL Alternative)
SELECT Title
FROM Books
WHERE AuthorID = 1
AND Title NOT IN (
    SELECT Title
    FROM Books
    WHERE AvailableCopies > 2
);

-- 12. DELETE
DELETE FROM Loans
WHERE MemberID = 1
AND BookID = 5
AND ReturnDate IS NULL;

-- 13. UPDATE
UPDATE Members
SET Email = 'mahshad.new@email.com'
WHERE MemberID = 2;

-- ============================================================
-- Results
-- ============================================================

SELECT 'After DELETE: Loans updated' AS Info;
SELECT * FROM Loans;

SELECT 'After UPDATE: Members with MemberID=2' AS Info;
SELECT * FROM Members WHERE MemberID = 2;
