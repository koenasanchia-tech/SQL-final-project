Question 1

DROP DATABASE IF EXISTS LibraryDB;
CREATE DATABASE LibraryDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE LibraryDB;

CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(255),
    MembershipDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    IsActive TINYINT(1) NOT NULL DEFAULT 1) 
    ENGINE=InnoDB;

CREATE TABLE Staff (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Role VARCHAR(50),
    HireDate DATE) 
    ENGINE=InnoDB;

CREATE TABLE Genres (
    GenreID INT AUTO_INCREMENT PRIMARY KEY,
    GenreName VARCHAR(100) NOT NULL UNIQUE) 
    ENGINE=InnoDB;

CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    ISBN VARCHAR(20) UNIQUE,
    Title VARCHAR(255) NOT NULL,
    Publisher VARCHAR(150),
    PublicationYear YEAR,
    Pages INT,
    GenreID INT,
    CopiesTotal INT NOT NULL DEFAULT 1,
    CopiesAvailable INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_books_genre FOREIGN KEY (GenreID) REFERENCES Genres(GenreID)
        ON DELETE SET NULL ON UPDATE CASCADE) 
        ENGINE=InnoDB;

CREATE INDEX idx_books_title ON Books(Title);

CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Biography TEXT) 
    ENGINE=InnoDB;

CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    CONSTRAINT fk_ba_book FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ba_author FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE ON UPDATE CASCADE) 			ENGINE=InnoDB;

CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    StaffID INT,
    LoanDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    Status ENUM('OnLoan','Returned','Overdue','Lost') NOT NULL DEFAULT 'OnLoan',
    CONSTRAINT fk_loans_book FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_loans_member FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_loans_staff FOREIGN KEY (StaffID) REFERENCES Staff(StaffID) ON DELETE SET NULL ON UPDATE CASCADE) 			ENGINE=InnoDB;

CREATE UNIQUE INDEX ux_active_loan ON Loans (BookID, MemberID)
    WHERE ReturnDate IS NULL;

CREATE TABLE Reservations (
    ReservationID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    ReservationDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    Status ENUM('Active','Cancelled','Fulfilled') NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_res_book FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_res_member FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE ON UPDATE CASCADE) 			ENGINE=InnoDB;

INSERT INTO Genres (GenreName) VALUES
('Science Fiction'),
('Fantasy'),
('Non-Fiction'),
('Mystery');

INSERT INTO Members (FirstName, LastName, Email, Phone, Address, MembershipDate)
VALUES
('John','Doe','john.doe@example.com','+27123456789','123 Main St, Johannesburg','2024-01-15'),
('Jane','Smith','jane.smith@example.com','+27111222333','45 Oak Rd, Cape Town','2023-10-02'),
('Emily','Clark','emily.clark@example.com','+27119998877','22 Rose Ave, Durban','2022-06-20');

INSERT INTO Staff (FirstName, LastName, Email, Role, HireDate)
VALUES
('Peter','Ng','peter.ng@example.com','Librarian','2020-05-10'),
('Selena','Moko','selena.moko@example.com','Assistant','2021-11-01');

INSERT INTO Authors (FirstName, LastName)
VALUES
('Isaac','Asimov'),
('J.K.','Rowling'),
('Malcolm','Gladwell'),
('Agatha','Christie');

INSERT INTO Books (ISBN, Title, Publisher, PublicationYear, Pages, GenreID, CopiesTotal, CopiesAvailable)
VALUES
('9780553294385','Foundation','Bantam','1951','255', 1, 3, 3),
('9780747532743','Harry Potter and the Philosopher''s Stone','Bloomsbury','1997','223', 2, 5, 4),
('9780316017923','Outliers','Little, Brown and Company','2008','309', 3, 2, 2),
('9780007119356','Murder on the Orient Express','HarperCollins','1934','256', 4, 1, 1);

INSERT INTO BookAuthors (BookID, AuthorID)
VALUES
(1,1),
(2,2), 
(3,3), 
(4,4); 

INSERT INTO Loans (BookID, MemberID, StaffID, LoanDate, DueDate, Status)
VALUES
(1, 1, 1, '2025-09-01', '2025-09-15', 'OnLoan'),
(2, 2, 2, '2025-08-25', '2025-09-08', 'Returned');

INSERT INTO Reservations (BookID, MemberID, ReservationDate, Status)
VALUES
(2, 1, '2025-09-03', 'Active');

UPDATE Books SET CopiesAvailable = CopiesAvailable - 1 WHERE BookID = 1;