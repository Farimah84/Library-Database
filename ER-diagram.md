```mermaid
erDiagram
    Members {
        INT MemberID PK
        STRING FirstName
        STRING LastName
        STRING Email
    }
    
    Authors {
        INT AuthorID PK
        STRING FirstName
        STRING LastName
        INT BirthYear
        STRING Country
    }
    
    Books {
        INT BookID PK
        STRING Title
        INT AuthorID FK
        STRING Publisher
        STRING Category
        INT AvailableCopies
    }
    
    Loans {
        INT LoanID PK
        INT MemberID FK
        INT BookID FK
        DATE LoanDate
        DATE ReturnDate
        STRING Status
    }
    
    Members ||--o{ Loans : "borrows"
    Books ||--o{ Loans : "has"
    Authors ||--o{ Books : "writes"
```
