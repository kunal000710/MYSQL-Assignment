------------------------------------------------
-- Assignment 2 
-------------------------------------------------

-- INSERT AUTHORS
INSERT INTO authors (author_id, author_name)
VALUES (3, 'George Orwell');

-- INSERT MEMBERS
INSERT INTO members (member_id, member_name, email, membership_type)
VALUES (3, 'Rahul Verma', 'rahul@gmail.com', 'General');

-- INSERT BOOKS
INSERT INTO books (book_id, title, author_id, price, copies)
VALUES (103, '1984', 3, 450.00, 6);

-- INSERT LIBRARIANS
INSERT INTO librarians (librarian_id, librarian_name, email, shift)
VALUES (3, 'Sunita', 'sunita@lib.com', 'Morning');

-- INSERT PUBLISHERS
INSERT INTO publishers (publisher_id, publisher_name, city)
VALUES (3, 'Penguin', 'Chennai');

-- INSERT BOOK_PUBLISHER
INSERT INTO book_publisher (book_id, publisher_id)
VALUES (103, 3);

-- INSERT ISSUES (LAST - FK dependent)
INSERT INTO issues (issue_id, book_id, member_id, librarian_id, issue_date, return_date)
VALUES (3, 103, 3, 3, '2025-02-01', NULL);

-- UPDATE BOOK PRICE
UPDATE books
SET price = 480.00
WHERE book_id = 103;

-- UPDATE MEMBER EMAIL
UPDATE members
SET email = 'rahul.verma@gmail.com'
WHERE member_id = 3;

-- UPDATE LIBRARIAN SHIFT
UPDATE librarians
SET shift = 'Evening'
WHERE librarian_id = 3;

-- UPDATE BOOK COPIES
UPDATE books
SET copies = copies + 2
WHERE book_id = 103;

-- DELETE ISSUES AFTER BOOK RETURN
DELETE FROM issues
WHERE return_date IS NOT NULL;

-- DELETE BOOK_PUBLISHER ENTRY
DELETE FROM book_publisher
WHERE publisher_id = 3;

-- DELETE PUBLISHER (ONLY AFTER ABOVE DELETE)
DELETE FROM publishers
WHERE publisher_id = 3;

DELETE FROM issues
WHERE member_id = 3;

DELETE FROM members
WHERE member_id = 3;

SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM issues;


