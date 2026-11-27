-- tables

CREATE TABLE members (
    member_id        NUMBER PRIMARY KEY,
    first_name       VARCHAR(50)  NOT NULL,
    last_name        VARCHAR(50)  NOT NULL,
    email            VARCHAR(100) UNIQUE NOT NULL,
    library_card_no  VARCHAR(30)  UNIQUE NOT NULL,
    phone            VARCHAR(25)
);

CREATE TABLE branches (
    branch_id  NUMBER PRIMARY KEY,
    city       VARCHAR(80)  NOT NULL,
    address    VARCHAR(150) NOT NULL,
    phone      VARCHAR(25)
);

CREATE TABLE books (
    book_id    NUMBER PRIMARY KEY,
    branch_id  NUMBER NOT NULL,
    title      VARCHAR(150) NOT NULL,
    isbn       VARCHAR(20)  UNIQUE NOT NULL,
    CONSTRAINT fk_books_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE loans (
    loan_id      NUMBER PRIMARY KEY,
    member_id    NUMBER NOT NULL,
    book_id      NUMBER NOT NULL,
    loan_date    DATE   NOT NULL,
    return_date  DATE   NOT NULL,
    CONSTRAINT fk_loans_member
        FOREIGN KEY (member_id) REFERENCES members(member_id),
    CONSTRAINT fk_loans_book
        FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT chk_loan_dates
        CHECK (return_date >= loan_date)
);

-- data

INSERT INTO members (member_id, first_name, last_name, email, library_card_no, phone)
VALUES (1, 'Davit', 'Grigoryan', 'davit.grigoryan@example.com', 'LIB1001', '+37491333333');

INSERT INTO members (member_id, first_name, last_name, email, library_card_no, phone)
VALUES (2, 'Mariam', 'Petrosyan', 'mariam.petrosyan@example.com', 'LIB1002', '+37493444444');

INSERT INTO members (member_id, first_name, last_name, email, library_card_no, phone)
VALUES (3, 'Tigran', 'Avetisyan', 'tigran.avetisyan@example.com', 'LIB1003', '+37494555555');

INSERT INTO branches (branch_id, city, address, phone)
VALUES (1, 'Yerevan', 'Tumanyan St 8', '+37410560001');

INSERT INTO branches (branch_id, city, address, phone)
VALUES (2, 'Vanadzor', 'Tigran Mets Ave 21', '+37432250002');

INSERT INTO books (book_id, branch_id, title, isbn)
VALUES (1, 1, 'The Master and Margarita', '9780141180144');

INSERT INTO books (book_id, branch_id, title, isbn)
VALUES (2, 1, '1984', '9780451524935');

INSERT INTO books (book_id, branch_id, title, isbn)
VALUES (3, 2, 'Crime and Punishment', '9780143058144');

INSERT INTO books (book_id, branch_id, title, isbn)
VALUES (4, 2, 'The Little Prince', '9780156012195');

INSERT INTO loans (loan_id, member_id, book_id, loan_date, return_date)
VALUES (1, 1, 1, DATE '2026-11-01', DATE '2026-11-15');

INSERT INTO loans (loan_id, member_id, book_id, loan_date, return_date)
VALUES (2, 1, 3, DATE '2026-11-18', DATE '2026-11-30');

INSERT INTO loans (loan_id, member_id, book_id, loan_date, return_date)
VALUES (3, 2, 2, DATE '2026-11-05', DATE '2026-11-12');

INSERT INTO loans (loan_id, member_id, book_id, loan_date, return_date)
VALUES (4, 3, 4, DATE '2026-11-10', DATE '2026-11-24');

INSERT INTO loans (loan_id, member_id, book_id, loan_date, return_date)
VALUES (5, 2, 1, DATE '2026-11-20', DATE '2026-12-04');

-- queries

SELECT * FROM members;

SELECT b.book_id, b.title, b.isbn, br.city, br.address
FROM books b
JOIN branches br ON b.branch_id = br.branch_id;

SELECT l.loan_id, m.first_name, m.last_name, b.title, l.loan_date, l.return_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b   ON l.book_id   = b.book_id;

SELECT l.loan_id, b.title, l.loan_date, l.return_date
FROM loans l
JOIN books b ON l.book_id = b.book_id
WHERE l.member_id = 1;

SELECT l.loan_id, m.first_name, m.last_name, l.loan_date, l.return_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
WHERE l.book_id = 1;

SELECT m.member_id, m.first_name, m.last_name, COUNT(l.loan_id) AS loan_count
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.first_name, m.last_name;

SELECT b.book_id, b.title, b.isbn, br.address
FROM books b
JOIN branches br ON b.branch_id = br.branch_id
WHERE br.city = 'Yerevan';

SELECT l.loan_id, m.first_name, m.last_name, b.title, l.loan_date, l.return_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b   ON l.book_id   = b.book_id
ORDER BY l.loan_date;
