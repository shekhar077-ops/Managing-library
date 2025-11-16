-- Library Management System SQL Script
-- Created as part of DBMS practice project

CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

--------------------------------------------------------------
-- 1. MEMBERS TABLE
--------------------------------------------------------------

DROP TABLE IF EXISTS Members;

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(120),
    phone VARCHAR(15),
    email VARCHAR(120),
    join_date DATE
);

INSERT INTO Members (member_name, phone, email, join_date) VALUES
('Amit Rao', '9876543210', 'amit.rao@mail.com', '2024-01-12'),
('Nisha Patil', '9988776655', 'nisha.patil@mail.com', '2024-02-05'),
('Mohit Singh', '9876001122', 'mohit.singh@mail.com', '2024-02-15'),
('Kavya Iyer', '7766554433', 'kavya.iyer@mail.com', '2024-03-01'),
('Suresh Sharma', '8009007001', 'suresh.s@mail.com', '2024-03-10'),
('Pooja Menon', '9090011122', 'pooja.menon@mail.com', '2024-03-12');

--------------------------------------------------------------
-- 2. BOOKS TABLE
--------------------------------------------------------------

DROP TABLE IF EXISTS Books;

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200),
    author VARCHAR(120),
    category VARCHAR(60),
    total_copies INT,
    available_copies INT
);

INSERT INTO Books (title, author, category, total_copies, available_copies) VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 6, 4),
('Atomic Habits', 'James Clear', 'Self Help', 5, 2),
('Clean Code', 'Robert C. Martin', 'Programming', 7, 5),
('Introduction to Algorithms', 'Cormen', 'Programming', 4, 3),
('Sherlock Holmes: The Complete Novels', 'Arthur Conan Doyle', 'Mystery', 3, 1),
('Sapiens', 'Yuval Noah Harari', 'History', 6, 4),
('Database System Concepts', 'Korth', 'Database', 5, 3),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 4, 2),
('The Power of Your Subconscious Mind', 'Joseph Murphy', 'Self Help', 3, 2),
('Python Crash Course', 'Eric Matthes', 'Programming', 6, 3);

--------------------------------------------------------------
-- 3. ISSUED BOOKS TABLE
--------------------------------------------------------------

DROP TABLE IF EXISTS IssuedBooks;

CREATE TABLE IssuedBooks (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO IssuedBooks (member_id, book_id, issue_date, return_date) VALUES
(1, 1, '2024-04-01', NULL),
(2, 3, '2024-04-02', '2024-04-10'),
(3, 4, '2024-04-05', NULL),
(1, 2, '2024-04-08', NULL),
(4, 5, '2024-04-10', NULL),
(6, 10, '2024-04-09', '2024-04-15'),
(5, 7, '2024-04-12', NULL);

--------------------------------------------------------------
-- 4. BASIC QUERIES
--------------------------------------------------------------

-- List all members
SELECT * FROM Members;

-- Show list of books
SELECT * FROM Books;

-- Books issued with member details
SELECT M.member_name, B.title, I.issue_date, I.return_date
FROM IssuedBooks I
JOIN Members M ON I.member_id = M.member_id
JOIN Books B ON I.book_id = B.book_id;

--------------------------------------------------------------
-- 5. USEFUL ANALYSIS QUERIES
--------------------------------------------------------------

-- How many books each member has issued
SELECT M.member_name, COUNT(I.issue_id) AS books_issued
FROM Members M
LEFT JOIN IssuedBooks I ON M.member_id = I.member_id
GROUP BY M.member_id
ORDER BY books_issued DESC;

-- All currently available books
SELECT title, author, available_copies
FROM Books
WHERE available_copies > 0;

-- Books that are not returned
SELECT B.title, M.member_name, I.issue_date
FROM IssuedBooks I
JOIN Books B ON I.book_id = B.book_id
JOIN Members M ON I.member_id = M.member_id
WHERE I.return_date IS NULL;

--------------------------------------------------------------
-- 6. BOOK ISSUE / RETURN UPDATES
--------------------------------------------------------------

-- When issuing a book
UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 2;

-- When returning a book
UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 2;
