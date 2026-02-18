
INSERT INTO library.publisher (name, address, phone) VALUES
('Penguin Random House', 'New York, NY', '212-555-1000'),
('HarperCollins', 'New York, NY', '212-555-2000'),
('Scholastic', 'New York, NY', '212-555-3000');

INSERT INTO library.book (title, publisher_name) VALUES
('1984', 'Penguin Random House'),
('To Kill a Mockingbird', 'HarperCollins'),
('Harry Potter and the Sorcerer''s Stone', 'Scholastic');

INSERT INTO library.book_authors (book_id, author_name) VALUES
(1, 'George Orwell'),
(2, 'Harper Lee'),
(3, 'J.K. Rowling');

INSERT INTO library.library_branch (branch_name, address) VALUES
('North Branch', '101 North St'),
('South Branch', '202 South St'),
('Downtown Branch', '303 Center Plaza');

INSERT INTO library.borrower (name, address, phone) VALUES
('Marcus Lee', '14 King Ave', '843-555-0101'),
('Tanya Brooks', '55 Queen St', '843-555-0202'),
('Daniel Cruz', '88 Harbor Rd', '843-555-0303');

INSERT INTO library.book_copies (book_id, branch_id, no_of_copies) VALUES
(1, 1, 8),
(2, 2, 5),
(3, 3, 10);

INSERT INTO library.book_loans (book_id, branch_id, card_no, date_out, due_date) VALUES
(1, 1, 1, '2026-03-10', '2026-03-24'),
(2, 2, 2, '2026-03-11', '2026-03-25'),
(3, 3, 3, '2026-03-12', '2026-03-26');

