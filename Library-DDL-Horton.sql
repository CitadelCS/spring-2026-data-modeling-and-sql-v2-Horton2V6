DROP SCHEMA IF EXISTS library CASCADE;
CREATE SCHEMA IF NOT EXISTS library;
SET search_path TO library;

CREATE TABLE library.publisher (
    name VARCHAR(200) NOT NULL,
    address VARCHAR(200) NULL,
    phone VARCHAR(200) NULL,
    PRIMARY KEY (name)
);

CREATE TABLE library.book (
    book_id INT GENERATED ALWAYS AS IDENTITY,
    title VARCHAR(200) NOT NULL,
    publisher_name VARCHAR(200) NOT NULL,
    PRIMARY KEY (book_id),
    UNIQUE (title, publisher_name),
    FOREIGN KEY (publisher_name) REFERENCES library.publisher(name)
);

CREATE TABLE library.book_authors (
    book_id INT NOT NULL,
    author_name VARCHAR(200) NOT NULL,
    PRIMARY KEY (book_id, author_name),
    FOREIGN KEY (book_id) REFERENCES library.book(book_id)
);

CREATE TABLE library.library_branch (
    branch_id INT GENERATED ALWAYS AS IDENTITY,
    branch_name VARCHAR(200) NOT NULL,
    address VARCHAR(200) NOT NULL,
    PRIMARY KEY (branch_id),
    UNIQUE (branch_name)
);

CREATE TABLE library.borrower (
    card_no INT GENERATED ALWAYS AS IDENTITY,
    name VARCHAR(200) NOT NULL,
    address VARCHAR(200),
    phone VARCHAR(25),
    primary key(card_no)
);

CREATE TABLE library.book_copies (
    book_id INT NOT NULL,
    branch_id INT NOT NULL,
    no_of_copies INT NOT NULL,
    PRIMARY KEY (book_id,branch_id),
    FOREIGN KEY (book_id) REFERENCES library.book(book_id),
    FOREIGN KEY (branch_id) REFERENCES library.library_branch(branch_id)
);

CREATE TABLE library.book_loans (
    book_id INT NOT NULL,
    branch_id INT NOT NULL,
    card_no INT NOT NULL,
    date_out DATE NOT NULL,
    due_date DATE NOT NULL,
    primary key (book_id, branch_id, card_no),
    FOREIGN KEY (book_id) REFERENCES library.book(book_id),
    FOREIGN KEY (branch_id) REFERENCES library.library_branch(branch_id),
    FOREIGN KEY (card_no) REFERENCES library.borrower(card_no)
);