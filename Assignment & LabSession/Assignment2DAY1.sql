------------------------------------------
-- ASSIGNMENT 2
------------------------------------
CREATE DATABASE LibraryDB;
USE LibraryDB;
select * from librarians;

-- CREATE PUBLISHERS TABLE

CREATE TABLE publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50)
);

-- CREATE BOOK_PUBLISHER TABLE (RELATION TABLE)
CREATE TABLE book_publisher (
    book_id INT,
    publisher_id INT,
    PRIMARY KEY (book_id, publisher_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id)
);

-- CREATE LIBRARIANS TABLE
CREATE TABLE librarians (
    librarian_id INT PRIMARY KEY,
    librarian_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    shift VARCHAR(20) CHECK (shift IN ('Morning', 'Evening'))
);

-- ALTER TABLE (ADD COLUMN)
ALTER TABLE issues
ADD librarian_id INT;

-- ADD FOREIGN KEY USING ALTER
ALTER TABLE issues
ADD FOREIGN KEY (librarian_id) REFERENCES librarians(librarian_id);

-- CREATE REDUNDANT TABLE
CREATE TABLE old_records (
    record_id INT,
    remarks VARCHAR(100)
);

-- DROP REDUNDANT TABLE
DROP TABLE old_records;
