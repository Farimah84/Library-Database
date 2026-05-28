-- ============================================================
-- Additional Queries (MySQL Version)
-- ============================================================

-- 14. Self Join

SELECT 
    A1.Title AS Book1,
    A2.Title AS Book2,
    A1.AuthorID
FROM Books A1
JOIN Books A2 
ON A1.AuthorID = A2.AuthorID 
AND A1.BookID < A2.BookID;

-- 15. Assignment Operator (Create Table As Select)

DROP TABLE IF EXISTS AvailableBooksSummary;
CREATE TABLE AvailableBooksSummary AS
SELECT Title, AvailableCopies
FROM Books
WHERE AvailableCopies > 0;

-- 16. Theta Join

SELECT B1.Title, B1.AvailableCopies
FROM Books B1
JOIN (
    SELECT AVG(AvailableCopies) AS AvgCopies 
    FROM Books
) B2
ON B1.AvailableCopies > B2.AvgCopies;

-- 17. Semi-Join

SELECT MemberID, FirstName, LastName
FROM Members
WHERE MemberID IN (
    SELECT DISTINCT MemberID 
    FROM Loans
);

-- 18. Outer Join

-- Left Join
SELECT 
    Books.Title,
    Loans.LoanID,
    Loans.LoanDate,
    Loans.Status
FROM Books
LEFT JOIN Loans 
ON Books.BookID = Loans.BookID;

-- RIGHT JOIN
SELECT 
    Books.Title,
    Loans.LoanID,
    Loans.LoanDate,
    Loans.Status
FROM Books
RIGHT JOIN Loans
ON Books.BookID = Loans.BookID;

-- FULL OUTER JOIN (MySQL Alternative)
SELECT 
    Books.Title,
    Loans.LoanID,
    Loans.LoanDate,
    Loans.Status
FROM Books
LEFT JOIN Loans
ON Books.BookID = Loans.BookID

UNION

SELECT 
    Books.Title,
    Loans.LoanID,
    Loans.LoanDate,
    Loans.Status
FROM Books
RIGHT JOIN Loans
ON Books.BookID = Loans.BookID;

-- 19. Rename Columns

SELECT 
    BookID AS 'شناسه_کتاب',
    Title AS 'عنوان',
    AvailableCopies AS 'تعداد_موجود'
FROM Books;

-- 20. Division (MySQL Alternative for EXCEPT)

SELECT M.MemberID, M.FirstName, M.LastName
FROM Members M
WHERE NOT EXISTS (
    SELECT B.BookID
    FROM Books B
    WHERE B.AuthorID = 1
    AND B.BookID NOT IN (
        SELECT L.BookID
        FROM Loans L
        WHERE L.MemberID = M.MemberID
    )
);

-- 21. Expansion (Recursive CTE)

WITH RECURSIVE ExpandBooks AS (
    SELECT 
        BookID, 
        Title, 
        AvailableCopies, 
        1 AS CopyNum
    FROM Books
    WHERE AvailableCopies > 0

    UNION ALL

    SELECT 
        BookID, 
        Title, 
        AvailableCopies, 
        CopyNum + 1
    FROM ExpandBooks
    WHERE CopyNum < AvailableCopies
)

SELECT BookID, Title, CopyNum
FROM ExpandBooks
ORDER BY BookID, CopyNum;

-- 22. GROUP BY

SELECT 
    Authors.AuthorID,
    CONCAT(Authors.FirstName, ' ', Authors.LastName) AS AuthorName,
    COUNT(Books.BookID) AS TotalBooks
FROM Authors
LEFT JOIN Books 
ON Authors.AuthorID = Books.AuthorID
GROUP BY Authors.AuthorID, Authors.FirstName, Authors.LastName;

-- 23. Nested Query

SELECT Title, AvailableCopies
FROM Books
WHERE BookID IN (
    SELECT BookID
    FROM Loans
    GROUP BY BookID
    HAVING COUNT(*) > (
        SELECT AVG(BookCount)
        FROM (
            SELECT COUNT(*) AS BookCount
            FROM Loans
            GROUP BY BookID
        ) AS TempTable
    )
);

-- 24. Aggregate Functions

SELECT 
    COUNT(*) AS TotalBooks,
    SUM(AvailableCopies) AS TotalAvailableCopies,
    AVG(AvailableCopies) AS AvgCopiesPerBook,
    (
        SELECT COUNT(*) 
        FROM Loans 
        WHERE Status = 'Borrowed'
    ) AS CurrentlyBorrowed
FROM Books;

-- 25. GROUP BY with HAVING

SELECT 
    Authors.AuthorID,
    CONCAT(Authors.FirstName, ' ', Authors.LastName) AS AuthorName,
    COUNT(Books.BookID) AS BookCount
FROM Authors
JOIN Books 
ON Authors.AuthorID = Books.AuthorID
GROUP BY Authors.AuthorID, Authors.FirstName, Authors.LastName
HAVING COUNT(Books.BookID) > 1;

-- 26. COUNT and GROUP BY

SELECT 
    M.MemberID, 
    M.FirstName, 
    M.LastName
FROM Members M
JOIN Loans L 
ON M.MemberID = L.MemberID
JOIN Books B 
ON L.BookID = B.BookID
WHERE B.Category = 'Political'
GROUP BY M.MemberID, M.FirstName, M.LastName
HAVING COUNT(DISTINCT B.BookID) = (
    SELECT COUNT(*) 
    FROM Books 
    WHERE Category = 'Political'
);

-- 27. VIEW

DROP VIEW IF EXISTS BookAuthor;
CREATE VIEW BookAuthor AS
SELECT 
    Books.Title, 
    Authors.FirstName, 
    Authors.LastName
FROM Books
JOIN Authors 
ON Books.AuthorID = Authors.AuthorID;

-- 28. INDEX

CREATE INDEX idx_email 
ON Members(Email);

CREATE INDEX idx_title 
ON Books(Title);
