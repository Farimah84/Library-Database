-- ============================================================
-- Complete Library Database (T-SQL / SQL Server Version)
-- ============================================================

IF DB_ID('LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;
GO
USE LibraryDB;
GO

-- حذف اشیاء وابسته به ترتیب صحیح
IF OBJECT_ID('dbo.BookAuthor', 'V') IS NOT NULL DROP VIEW dbo.BookAuthor;
IF OBJECT_ID('dbo.AvailableBooksSummary', 'U') IS NOT NULL DROP TABLE dbo.AvailableBooksSummary;
IF OBJECT_ID('dbo.Loans', 'U') IS NOT NULL DROP TABLE dbo.Loans;
IF OBJECT_ID('dbo.Books', 'U') IS NOT NULL DROP TABLE dbo.Books;
IF OBJECT_ID('dbo.Authors', 'U') IS NOT NULL DROP TABLE dbo.Authors;
IF OBJECT_ID('dbo.Members', 'U') IS NOT NULL DROP TABLE dbo.Members;
GO

-- ============================================================
-- Tables
-- ============================================================

CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(30) NOT NULL,
    LastName  NVARCHAR(30) NOT NULL,
    Email     NVARCHAR(50)
);
GO

CREATE TABLE Authors (
    AuthorID  INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(30) NOT NULL,
    LastName  NVARCHAR(30) NOT NULL,
    BirthYear INT,
    Country   NVARCHAR(30)
);
GO

CREATE TABLE Books (
    BookID          INT IDENTITY(1,1) PRIMARY KEY,
    Title           NVARCHAR(100) NOT NULL,
    AuthorID        INT NOT NULL,
    Publisher       NVARCHAR(50),
    Category        NVARCHAR(30),
    AvailableCopies INT DEFAULT 1,
    CONSTRAINT fk_books_authors
        FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
        ON DELETE CASCADE
);
GO

CREATE TABLE Loans (
    LoanID     INT IDENTITY(1,1) PRIMARY KEY,
    MemberID   INT NOT NULL,
    BookID     INT NOT NULL,
    LoanDate   DATE NOT NULL,
    ReturnDate DATE,
    Status     NVARCHAR(20) DEFAULT 'Borrowed',
    CONSTRAINT fk_loans_members
        FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
        ON DELETE CASCADE,
    CONSTRAINT fk_loans_books
        FOREIGN KEY (BookID) REFERENCES Books(BookID)
        ON DELETE CASCADE
);
GO

-- ============================================================
-- Insert Data
-- ============================================================

INSERT INTO Members (FirstName, LastName, Email) VALUES
('Farimah', 'Nourpanah',     'farimah.nourpanah@email.com'),
('Mahshad', 'Salehi',        'mahshad.salehi@email.com'),
('Babak',   'Matin Azad',    'babak.matin@email.com'),
('Shabnam', 'Shapoury',      'shabnam.shapoury@email.com'),
('Artin',   'Panahi',        'artin.panahi@email.com'),
('Reza',    'Mohammadi',     'reza.mohammadi@email.com'),
('Bita',    'Ahmadi',        'bita.ahmadi@email.com');

INSERT INTO Authors (FirstName, LastName, BirthYear, Country) VALUES
('George',   'Orwell',      1903, 'England'),
('Virginia', 'Woolf',       1882, 'England'),
('Forough',  'Farrokhzad',  1934, 'Iran'),
('Bahram',   'Beizai',      1938, 'Iran'),
('Samad',    'Behrangi',    1939, 'Iran'),
('Hafez',    'Shirazi',     1315, 'Iran'),
('Franz',    'Kafka',       1883, 'Czech Republic');

INSERT INTO Books (Title, AuthorID, Publisher, Category, AvailableCopies) VALUES
('1984',                          1, 'Niloufar Publishing',     'Political',            3),
('Animal Farm',                   1, 'Mahi Publishing',         'Political',            2),
('A Room of Ones Own',            2, 'Niloufar Publishing',     'Feminism',             2),
('The Complete Poems of Forough', 3, 'Negah Publishing',        'Poetical',             4),
('Siavash-Khani',                 4, 'Roushan-Fekran Publishing','Dramatic Literature',  1),
('Little Black Fish',             5, 'Nazar Publishing',        'Narrative Fiction',    3),
('Divan-e Hafez',                 6, 'Nazar Publishing',        'Poetical',             5),
('The Metamorphosis',             7, 'Mahi Publishing',         'Fiction',              2),
('Persepolis',                    4, 'Niloufar Publishing',     'Graphic Novel',        1),
('The Trial',                     7, 'Niloufar Publishing',     'Fiction',              0);

INSERT INTO Loans (MemberID, BookID, LoanDate, ReturnDate, Status) VALUES
(1, 1,  '2024-06-01', '2024-06-14', 'Returned'),
(2, 3,  '2024-06-05', '2024-06-18', 'Returned'),
(3, 4,  '2024-06-10', '2024-06-23', 'Returned'),
(1, 5,  '2024-06-15', NULL,         'Borrowed'),
(4, 1,  '2024-06-20', NULL,         'Overdue'),
(5, 6,  '2024-06-25', '2024-07-05', 'Returned'),
(2, 7,  '2024-07-01', NULL,         'Borrowed'),
(6, 8,  '2024-07-05', NULL,         'Borrowed'),
(7, 9,  '2024-07-10', NULL,         'Overdue'),
(3, 10, '2024-07-12', NULL,         'Borrowed'),
(4, 2,  '2024-07-15', '2024-07-22', 'Returned');
GO

-- ============================================================
-- Queries (complete-form.sql)
-- ============================================================

SELECT * FROM Members;
SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Loans;

-- 1. SELECT WHERE LIKE
SELECT * FROM Members WHERE FirstName LIKE 'F%';

-- 2. BETWEEN
SELECT Title, AvailableCopies
FROM Books
WHERE AvailableCopies BETWEEN 2 AND 4;

-- 3. IN
SELECT Title, Category
FROM Books
WHERE Category IN ('Political', 'Feminism');

-- 4. DISTINCT
SELECT DISTINCT Category FROM Books;

-- 5. ORDER BY
SELECT FirstName, LastName
FROM Members
ORDER BY LastName DESC;

-- 6. CROSS JOIN
SELECT M.FirstName, B.Title
FROM Members M
CROSS JOIN Books B;

-- 7. JOIN
SELECT B.Title,
       A.FirstName + ' ' + A.LastName AS AuthorName
FROM Books B
JOIN Authors A ON B.AuthorID = A.AuthorID;

-- 8. JOIN with three tables
SELECT L.LoanID,
       M.FirstName + ' ' + M.LastName AS MemberName,
       B.Title AS BookTitle,
       L.LoanDate,
       L.Status
FROM Loans L
JOIN Members M ON L.MemberID = M.MemberID
JOIN Books   B ON L.BookID   = B.BookID;

-- 9. UNION
SELECT Title FROM Books WHERE AuthorID = 1
UNION
SELECT Title FROM Books WHERE AvailableCopies > 2;

-- 10. INTERSECT (T-SQL native)
SELECT Title FROM Books WHERE AuthorID = 1
INTERSECT
SELECT Title FROM Books WHERE AvailableCopies > 2;

-- 11. EXCEPT (T-SQL native)
SELECT Title FROM Books WHERE AuthorID = 1
EXCEPT
SELECT Title FROM Books WHERE AvailableCopies > 2;

-- 12. DELETE
DELETE FROM Loans
WHERE MemberID = 1 AND BookID = 5 AND ReturnDate IS NULL;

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
GO

-- ============================================================
-- Additional Queries (extra-queries.sql)
-- ============================================================

-- 14. Self Join
SELECT A1.Title AS Book1,
       A2.Title AS Book2,
       A1.AuthorID
FROM Books A1
JOIN Books A2
  ON A1.AuthorID = A2.AuthorID
 AND A1.BookID  < A2.BookID;

-- 15. Assignment Operator (Create Table As Select)
IF OBJECT_ID('dbo.AvailableBooksSummary', 'U') IS NOT NULL
    DROP TABLE dbo.AvailableBooksSummary;

SELECT Title, AvailableCopies
INTO dbo.AvailableBooksSummary
FROM Books
WHERE AvailableCopies > 0;

-- 16. Theta Join
SELECT B1.Title, B1.AvailableCopies
FROM Books B1
CROSS JOIN (SELECT AVG(CAST(AvailableCopies AS FLOAT)) AS AvgCopies FROM Books) B2
WHERE B1.AvailableCopies > B2.AvgCopies;

-- 17. Semi-Join
SELECT MemberID, FirstName, LastName
FROM Members
WHERE MemberID IN (SELECT DISTINCT MemberID FROM Loans);

-- 18. Outer Join
-- Left Join
SELECT B.Title, L.LoanID, L.LoanDate, L.Status
FROM Books B
LEFT JOIN Loans L ON B.BookID = L.BookID;

-- Right Join
SELECT B.Title, L.LoanID, L.LoanDate, L.Status
FROM Books B
RIGHT JOIN Loans L ON B.BookID = L.BookID;

-- FULL OUTER JOIN (T-SQL native)
SELECT B.Title, L.LoanID, L.LoanDate, L.Status
FROM Books B
FULL OUTER JOIN Loans L ON B.BookID = L.BookID;

-- 19. Rename Columns (alias with Persian names)
SELECT BookID          AS [شناسه_کتاب],
       Title           AS [عنوان],
       AvailableCopies AS [تعداد_موجود]
FROM Books;

-- 20. Division (T-SQL alternative for relational division)
SELECT M.MemberID, M.FirstName, M.LastName
FROM Members M
WHERE NOT EXISTS (
    SELECT 1
    FROM Books B
    WHERE B.AuthorID = 1
      AND NOT EXISTS (
          SELECT 1
          FROM Loans L
          WHERE L.MemberID = M.MemberID
            AND L.BookID   = B.BookID
      )
);

-- 21. Expansion (Recursive CTE)
WITH ExpandBooks AS (
    SELECT BookID, Title, AvailableCopies, 1 AS CopyNum
    FROM Books
    WHERE AvailableCopies > 0

    UNION ALL

    SELECT BookID, Title, AvailableCopies, CopyNum + 1
    FROM ExpandBooks
    WHERE CopyNum < AvailableCopies
)
SELECT BookID, Title, CopyNum
FROM ExpandBooks
ORDER BY BookID, CopyNum
OPTION (MAXRECURSION 1000);

-- 22. GROUP BY
SELECT A.AuthorID,
       A.FirstName + ' ' + A.LastName AS AuthorName,
       COUNT(B.BookID) AS TotalBooks
FROM Authors A
LEFT JOIN Books B ON A.AuthorID = B.AuthorID
GROUP BY A.AuthorID, A.FirstName, A.LastName;

-- 23. Nested Query
SELECT Title, AvailableCopies
FROM Books
WHERE BookID IN (
    SELECT BookID
    FROM Loans
    GROUP BY BookID
    HAVING COUNT(*) > (
        SELECT AVG(CAST(BookCount AS FLOAT))
        FROM (
            SELECT COUNT(*) AS BookCount
            FROM Loans
            GROUP BY BookID
        ) AS TempTable
    )
);

-- 24. Aggregate Functions
SELECT COUNT(*)                              AS TotalBooks,
       SUM(AvailableCopies)                  AS TotalAvailableCopies,
       AVG(CAST(AvailableCopies AS FLOAT))   AS AvgCopiesPerBook,
       (SELECT COUNT(*) FROM Loans WHERE Status = 'Borrowed') AS CurrentlyBorrowed
FROM Books;

-- 25. GROUP BY with HAVING
SELECT A.AuthorID,
       A.FirstName + ' ' + A.LastName AS AuthorName,
       COUNT(B.BookID) AS BookCount
FROM Authors A
JOIN Books B ON A.AuthorID = B.AuthorID
GROUP BY A.AuthorID, A.FirstName, A.LastName
HAVING COUNT(B.BookID) > 1;

-- 26. COUNT and GROUP BY
SELECT M.MemberID, M.FirstName, M.LastName
FROM Members M
JOIN Loans L ON M.MemberID = L.MemberID
JOIN Books B ON L.BookID   = B.BookID
WHERE B.Category = 'Political'
GROUP BY M.MemberID, M.FirstName, M.LastName
HAVING COUNT(DISTINCT B.BookID) = (
    SELECT COUNT(*) FROM Books WHERE Category = 'Political'
);

-- 27. VIEW
IF OBJECT_ID('dbo.BookAuthor', 'V') IS NOT NULL
    DROP VIEW dbo.BookAuthor;
GO
CREATE VIEW dbo.BookAuthor AS
SELECT B.Title,
       A.FirstName,
       A.LastName
FROM Books B
JOIN Authors A ON B.AuthorID = A.AuthorID;
GO

-- 28. INDEX
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'idx_email' AND object_id = OBJECT_ID('dbo.Members'))
    CREATE INDEX idx_email ON dbo.Members(Email);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'idx_title' AND object_id = OBJECT_ID('dbo.Books'))
    CREATE INDEX idx_title ON dbo.Books(Title);
GO
