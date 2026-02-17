create database LibrarySystem

use LibrarySystem

create table libraries
(
id int identity(1,1) primary key,
libName nvarchar (20) not null,
liblocation nvarchar (20)not null, 
estaiblished_year int, 
contactNumber nvarchar (20) not null,
)

create table Book
(
id int identity(1,1)primary key,
ISBN nvarchar (20) UNIQUE  not null,
title nvarchar (100) not null,
genre nvarchar (20) not null,
CHECK (Genre IN ('Fiction', 'Non-fiction', 'Reference', 'Children')),
price DECIMAL(10,2) NOT NULL
        CHECK (Price > 0),
IsAvailable BIT DEFAULT 1,
shelflocation nvarchar (50) not null,
LibraryID INT NOT NULL,
MemberID INT not null,

FOREIGN KEY (LibraryID) REFERENCES libraries(id)
)


create table Members
(
id int identity(1,1)primary key,
membershipstart_date date not null,
phonenumber int,
email nvarchar(20) not null,
fullname nvarchar(20),
)

create table Review

(

Rating INT NOT NULL
     CHECK (Rating BETWEEN 1 AND 5),

Comments NVARCHAR(200) DEFAULT 'No comments',
ReviewDate DATE NOT NULL,
MemberID INT NOT NULL,
BookID INT NOT NULL,
 
FOREIGN KEY (MemberID) REFERENCES Members(id),
FOREIGN KEY (BookID) REFERENCES Book(id)


)

create table staff
(
id int identity(1,1)primary key,
position nvarchar(50) not null,
contactNumber nvarchar(20) not null,
fullName nvarchar(100) not null,
LibraryID int,

FOREIGN KEY (LibraryID) REFERENCES libraries(id)
)

create table Loans

(
LoanID INT IDENTITY(1,1) PRIMARY KEY,

MemberID INT NOT NULL,

BookID INT NOT NULL,

LoanDate DATE NOT NULL,

DueDate DATE NOT NULL,

ReturnDate DATE NULL,

Status NVARCHAR(20) NOT NULL
        DEFAULT 'Issued'
        CHECK (Status IN ('Issued', 'Returned', 'Overdue')),

    CONSTRAINT CHK_Loan_ReturnDate
        CHECK (ReturnDate IS NULL OR ReturnDate >= LoanDate),

    CONSTRAINT FK_Loan_Member
    
	FOREIGN KEY (MemberID) REFERENCES Members(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT FK_Loan_Book
        FOREIGN KEY (BookID)REFERENCES Book(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
)


create table paymats
(
paymentsdate date not null,
Amount DECIMAL(10,2) NOT NULL
        CHECK (Amount > 0),

Method NVARCHAR(50),
LoansID int,

        FOREIGN KEY (LoansID)REFERENCES Loans(LoanID)
)

ALTER TABLE Book
add MemberID1 int FOREIGN KEY REFERENCES Members(id);

INSERT INTO libraries (libName, liblocation, estaiblished_year, contactNumber)
VALUES
('Central Library', 'Muscat', 2005, '24567890'),
('City Library', 'Sohar', 2010, '26789012'),
('Knowledge Hub', 'Salalah', 2015, '23456789');

INSERT INTO Members (membershipstart_date, phonenumber, email, fullname)
VALUES
('2024-01-01', 91234567, 'ali@email.com', 'Ali Ahmed'),
('2024-02-01', 92345678, 'fatma@email.com', 'Fatma Said'),
('2024-03-01', 93456789, 'moh@email.com', 'Mohammed Ali');

INSERT INTO Book (ISBN, title, genre, price, shelflocation, LibraryID, MemberID)
VALUES
('ISBN001', 'SQL Basics', 'Reference', 15.50, 'A1', 1, 1),
('ISBN002', 'Story Book', 'Fiction', 10.00, 'B2', 2, 2),
('ISBN003', 'Kids Math', 'Children', 8.75, 'C3', 3, 3);

INSERT INTO staff (position, contactNumber, fullName, LibraryID)
VALUES
('Manager', '90000001', 'Salim Hassan', 1),
('Assistant', '90000002', 'Noura Ali', 2),
('Clerk', '90000003', 'Hamed Said', 3);


INSERT INTO Loans (MemberID, BookID, LoanDate, DueDate, ReturnDate, Status)
VALUES
(1, 1, '2025-01-01', '2025-01-10', '2025-01-09', 'Returned'),
(2, 2, '2025-02-01', '2025-02-10', NULL, 'Issued'),
(3, 3, '2025-03-01', '2025-03-10', NULL, 'Overdue');

INSERT INTO paymats (paymentsdate, Amount, Method, LoansID)
VALUES
('2025-01-09', 5.00, 'Cash', 1),
('2025-03-15', 3.50, 'Card', 3);

INSERT INTO Review (Rating, Comments, ReviewDate, MemberID, BookID)
VALUES
(5, 'Excellent book', '2025-01-05', 1, 1),
(4, DEFAULT, '2025-02-05', 2, 2),
(3, 'Good for kids', '2025-03-05', 3, 3);



SELECT *
FROM libraries;

SELECT *FROM Book;
SELECT *
FROM Members;

SELECT libName, liblocation
FROM libraries;

SELECT title, genre, price
FROM Book;


SELECT fullname, email
FROM Members;


SELECT id, fullName, position
FROM staff;

SELECT *
FROM Book
WHERE genre = 'Fiction';

SELECT *
FROM libraries
WHERE liblocation = 'New York';

SELECT *
FROM Book
WHERE IsAvailable = 1;

SELECT *
FROM staff
WHERE position = 'Librarian';

SELECT *
FROM Loans
WHERE Status = 'Overdue';


SELECT *
FROM Book
WHERE price > 20;


SELECT *
FROM libraries
WHERE estaiblished_year < 2000;

SELECT *
FROM paymats
WHERE Amount >= 10;


SELECT *
FROM Book
WHERE price <= 15;

SELECT *
FROM Review
WHERE Rating != 5;

SELECT *
FROM Book
WHERE genre = 'Fiction'
  AND IsAvailable = 1;

SELECT *
FROM Book
WHERE genre = 'Fiction'
  OR genre= 'Children' ;


SELECT *
FROM libraries
WHERE estaiblished_year > 2010
 AND liblocation = 'California' ;

SELECT *
FROM Book
WHERE Price >= 10 AND Price <=
30;


SELECT *
FROM Loans
WHERE Status <> 'Returned';


SELECT *
FROM Book
ORDER BY title ASC;

SELECT *
FROM Book
ORDER BY price DESC;

SELECT *
FROM Members
ORDER BY membershipstart_date DESC;

SELECT *
FROM libraries
ORDER BY estaiblished_year ASC;

SELECT *
FROM Review
ORDER BY Rating DESC, ReviewDate ASC;


SELECT DISTINCT genre
FROM Book;


SELECT DISTINCT liblocation
FROM libraries;


SELECT DISTINCT position
FROM staff;


SELECT DISTINCT Status
FROM loans;

SELECT TOP 5 *
FROM Book
ORDER BY price DESC;

SELECT TOP 10 *
FROM Members
ORDER BY membershipstart_date ASC;

SELECT TOP 3 *
FROM libraries
ORDER BY estaiblished_year ASC;


SELECT TOP 5 *
FROM Review
ORDER BY Rating DESC;

SELECT *
FROM Book
WHERE title LIKE 'The%';

SELECT *
FROM Members
WHERE email LIKE '%gmail.com%';


SELECT *
FROM libraries
WHERE libName LIKE '%Library';


SELECT *
FROM Book
WHERE title LIKE '%Adventure%';

SELECT *
FROM staff
WHERE fullName LIKE 'J%';


SELECT *
FROM Loans
WHERE ReturnDate IS NULL;


SELECT *
FROM Loans
WHERE ReturnDate IS NOT NULL;


SELECT *
FROM Review
WHERE Comments IS NULL
   OR Comments = 'No comments';


SELECT *
FROM Book
WHERE genre = 'Fiction'
  AND IsAvailable = 1
  AND price < 25
ORDER BY price ASC;


SELECT TOP 5 *
FROM Loans
WHERE Status = 'Overdue'
ORDER BY DueDate DESC;


SELECT *
FROM libraries
WHERE (liblocation = 'New York'
       OR liblocation = 'California')
  AND estaiblished_year > 2005
ORDER BY libName ASC;


SELECT *
FROM Book
WHERE (genre = 'Fiction' OR genre = 'Children')
  AND price BETWEEN 10 AND 30
  AND IsAvailable = 1;


SELECT *
FROM Members
WHERE YEAR(membershipstart_date) IN (2023, 2024)
  AND email LIKE '%gmail.com'
ORDER BY membershipstart_date ASC;


SELECT TOP 10 *
FROM Book
WHERE (genre = 'Fiction' OR genre = 'Non-fiction')
  AND IsAvailable = 1
ORDER BY price DESC;



SELECT *
FROM Loans
WHERE YEAR(LoanDate) = 2024
  AND ReturnDate IS NULL
ORDER BY LoanDate ASC;


SELECT S.fullName, S.position, L.libName, L.estaiblished_year
FROM staff S
JOIN libraries L ON S.LibraryID = L.id
WHERE L.estaiblished_year < 2010
  AND (S.position = 'Librarian'
       OR S.position = 'Assistant');


SELECT B.*
FROM Book B
LEFT JOIN Review R ON B.id = R.BookID
WHERE R.BookID IS NULL;



SELECT L.LoanID,
       B.title AS BookTitle,
       L.LoanDate,
       L.DueDate
FROM Loans L
INNER JOIN Book B
    ON L.BookID = B.id;

	SELECT S.fullName AS StaffFullName,
       S.position,
       L.libName AS LibraryName,
       L.liblocation AS LibraryLocation
FROM staff S
INNER JOIN libraries L
    ON S.LibraryID = L.id;

SELECT B.title AS BookTitle,
       B.genre,
       B.price,
       L.libName AS LibraryName,
       L.liblocation AS LibraryLocation
FROM Book B
INNER JOIN libraries L
    ON B.LibraryID = L.id;


SELECT M.fullname AS MemberFullName,
       R.Rating,
       R.Comments,
       R.ReviewDate
FROM Review R
INNER JOIN Members M
    ON R.MemberID = M.id;


SELECT B.title AS BookTitle,
       R.Rating,
       R.Comments,
       R.ReviewDate
FROM Review R
INNER JOIN Book B
    ON R.BookID = B.id;

SELECT L.LoanID,
       P.paymentsdate AS PaymentDate,
       P.Amount,
       P.Method AS PaymentMethod,
       L.Status
FROM paymats P
INNER JOIN Loans L
    ON P.LoansID = L.LoanID;


SELECT M.fullname AS MemberFullName,
       B.title AS BookTitle,
       L.LoanDate,
       L.DueDate,
       L.Status
FROM Loans L
INNER JOIN Members M
    ON L.MemberID = M.id
INNER JOIN Book B
    ON L.BookID = B.id;


SELECT M.fullname AS MemberFullName,
       B.title AS BookTitle,
       R.Rating,
       R.Comments
FROM Review R
INNER JOIN Members M
    ON R.MemberID = M.id
INNER JOIN Book B
    ON R.BookID = B.id;



SELECT B.title AS BookTitle,
       B.genre,
       L.libName AS LibraryName,
       L.liblocation AS LibraryLocation,
       L.contactNumber
FROM Book B
INNER JOIN libraries L
    ON B.LibraryID = L.id;



SELECT M.fullname AS MemberFullName,
       M.email,
       B.title AS BookTitle,
       B.genre,
       L.LoanDate,
       L.DueDate,
       L.ReturnDate,
       L.Status
FROM Loans L
INNER JOIN Members M
    ON L.MemberID = M.id
INNER JOIN Book B
    ON L.BookID = B.id;


SELECT B.title AS BookTitle,
       B.genre,
       R.Rating,
       R.Comments
FROM Book B
LEFT JOIN Review R
    ON B.id = R.BookID;



SELECT M.fullname AS MemberFullName,
       M.email,
       L.LoanDate,
       L.DueDate,
       L.Status
FROM Members M
LEFT JOIN Loans L
    ON M.id = L.MemberID;



SELECT L.LoanID,
       L.LoanDate,
       L.Status,
       P.paymentsdate AS PaymentDate,
       P.Amount
FROM Loans L
LEFT JOIN paymats P
    ON L.LoanID = P.LoansID;




SELECT L.libName AS LibraryName,
       L.liblocation,
       S.fullName AS StaffFullName,
       S.position
FROM libraries L
LEFT JOIN staff S
    ON L.id = S.LibraryID;



SELECT M.fullname AS MemberFullName,
       M.email
FROM Members M
LEFT JOIN Loans L
    ON M.id = L.MemberID
WHERE L.LoanID IS NULL;



SELECT B.title AS BookTitle,
       B.genre,
       B.price
FROM Book B
LEFT JOIN Review R
    ON B.id = R.BookID
WHERE R.BookID IS NULL;


SELECT B.title AS BookTitle,
       M.fullname AS MemberFullName,
       R.Rating,
       R.Comments
FROM Book B
LEFT JOIN Review R
    ON B.id = R.BookID
LEFT JOIN Members M
    ON R.MemberID = M.id;


SELECT B.title AS BookTitle,
       B.genre,
       R.Rating,
       R.Comments
FROM Review R
RIGHT JOIN Book B
    ON R.BookID = B.id;


SELECT M.fullname AS MemberFullName,
       M.email,
       L.LoanDate,
       L.DueDate,
       L.Status
FROM Loans L
RIGHT JOIN Members M
    ON M.id = L.MemberID;


SELECT L.libName AS LibraryName,
       B.title AS BookTitle,
       B.genre
FROM libraries L
RIGHT JOIN Book B
    ON L.id = B.LibraryID;



SELECT S.fullName,
       S.position,
       L.libName
FROM staff S
LEFT JOIN libraries L
    ON S.LibraryID = L.id;


SELECT B.title AS BookTitle,
       R.Rating,
       R.Comments
FROM Book B
FULL OUTER JOIN Review R
    ON B.id = R.BookID;



SELECT L.LoanID,
       L.LoanDate,
       P.paymentsdate AS PaymentDate,
       P.Amount
FROM Loans L
FULL OUTER JOIN paymats P
    ON L.LoanID = P.LoansID;



SELECT M.fullname AS MemberFullName,
       B.title AS BookTitle,
       L.LoanDate,
       L.Status
FROM Members M
FULL OUTER JOIN Loans L
    ON M.id = L.MemberID
FULL OUTER JOIN Book B
    ON L.BookID = B.id;




SELECT M.fullname AS MemberFullName,
       L.LoanDate,
       L.DueDate,
       L.Status,
       P.paymentsdate AS PaymentDate,
       P.Amount
FROM Loans L
INNER JOIN Members M
    ON L.MemberID = M.id
LEFT JOIN paymats P
    ON L.LoanID = P.LoansID
WHERE L.Status = 'Issued';



SELECT L.libName AS LibraryName,
       B.title AS BookTitle,
       B.genre,
       R.Rating,
       R.Comments
FROM Book B
INNER JOIN libraries L
    ON B.LibraryID = L.id
LEFT JOIN Review R
    ON B.id = R.BookID;



SELECT M.fullname AS MemberFullName,
       B.title AS BookTitle,
       L2.libName AS LibraryName,
       L.LoanDate,
       L.ReturnDate
FROM Members M
INNER JOIN Loans L
    ON M.id = L.MemberID
INNER JOIN Book B
    ON L.BookID = B.id
INNER JOIN libraries L2
    ON B.LibraryID = L2.id;





SELECT L.libName AS LibraryName,
       COUNT(DISTINCT B.id) AS TotalBooks,
       COUNT(DISTINCT S.id) AS TotalStaff,
       COUNT(DISTINCT LO.LoanID) AS TotalLoans
FROM libraries L
LEFT JOIN Book B
    ON L.id = B.LibraryID
LEFT JOIN staff S
    ON L.id = S.LibraryID
LEFT JOIN Loans LO
    ON B.id = LO.BookID
GROUP BY L.libName;




SELECT M.fullname AS FullName,
       M.email,
       COUNT(DISTINCT L.LoanID) AS TotalLoans,
       COUNT(DISTINCT R.BookID) AS TotalReviewsWritten
FROM Members M
LEFT JOIN Loans L
    ON M.id = L.MemberID
LEFT JOIN Review R
    ON M.id = R.MemberID
GROUP BY M.fullname, M.email;




SELECT B.title AS BookTitle,
       L.libName AS LibraryName,
       COUNT(DISTINCT LO.LoanID) AS TimesBorrowed,
       AVG(CAST(R.Rating AS FLOAT)) AS AverageRating,
       COUNT(DISTINCT R.MemberID) AS TotalReviews
FROM Book B
INNER JOIN libraries L
    ON B.LibraryID = L.id
LEFT JOIN Loans LO
    ON B.id = LO.BookID
LEFT JOIN Review R
    ON B.id = R.BookID
GROUP BY B.title, L.libName;




SELECT M.fullname AS MemberName,
       M.email,
       B.title AS BookTitle,
       L2.libName AS LibraryName,
       DATEDIFF(DAY, L.DueDate, GETDATE()) AS DaysOverdue,
       P.Amount AS FinePaid
FROM Loans L
INNER JOIN Members M
    ON L.MemberID = M.id
INNER JOIN Book B
    ON L.BookID = B.id
INNER JOIN libraries L2
    ON B.LibraryID = L2.id
LEFT JOIN paymats P
    ON L.LoanID = P.LoansID
WHERE L.Status = 'Overdue';




SELECT M.fullname AS MemberName,
       B.title AS BookTitle,
       B.genre,
       L2.liblocation AS LibraryLocation,
       LO.LoanDate,
       LO.ReturnDate,
       DATEDIFF(DAY, LO.LoanDate,
                ISNULL(LO.ReturnDate, GETDATE())) AS DaysBorrowed,
       R.Rating AS RatingGiven
FROM Members M
INNER JOIN Loans LO
    ON M.id = LO.MemberID
INNER JOIN Book B
    ON LO.BookID = B.id
INNER JOIN libraries L2
    ON B.LibraryID = L2.id
LEFT JOIN Review R
    ON M.id = R.MemberID
   AND B.id = R.BookID;



SELECT B.title AS BookTitle,
       B.genre,
       B.price,
       L.libName AS LibraryName
FROM Book B
LEFT JOIN Loans LO
    ON B.id = LO.BookID
INNER JOIN libraries L
    ON B.LibraryID = L.id
WHERE LO.LoanID IS NULL;






SELECT M.fullname,
       M.email
FROM Members M
LEFT JOIN Loans L
    ON M.id = L.MemberID
LEFT JOIN Review R
    ON M.id = R.MemberID
WHERE L.LoanID IS NULL
  AND R.BookID IS NULL;





SELECT S.fullName AS StaffName,
       S.position,
       L.libName AS LibraryName,
       COUNT(DISTINCT B.id) AS NumberOfBooks,
       COUNT(DISTINCT LO.LoanID) AS NumberOfActiveLoans
FROM staff S
INNER JOIN libraries L
    ON S.LibraryID = L.id
LEFT JOIN Book B
    ON L.id = B.LibraryID
LEFT JOIN Loans LO
    ON B.id = LO.BookID
   AND LO.Status = 'Issued'
GROUP BY S.fullName, S.position, L.libName;

