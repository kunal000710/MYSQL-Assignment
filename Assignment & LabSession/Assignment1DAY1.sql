
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- CREATE AUTHORS TABLE
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL UNIQUE
);

-- CREATE BOOKS TABLE
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INT,
    price DECIMAL(6,2) CHECK (price > 0),
    copies INT CHECK (copies >= 0),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- CREATE MEMBERS TABLE
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(20)
        CHECK (membership_type IN ('Student', 'Staff', 'General'))
);

-- CREATE ISSUES TABLE
CREATE TABLE issues (
    issue_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

select * from members;