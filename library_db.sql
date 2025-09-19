-- Library Management System Database
-- Created by [Vinceobrian] for [Power Learn Project/Database - Assignment ]
-- Date: [09/20/2025]

-- Create the database
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Table: authors
-- Stores author information
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    country VARCHAR(50)
);

-- Table: publishers
-- Stores publisher information
CREATE TABLE publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    address TEXT,
    phone VARCHAR(20)
);

-- Table: books
-- Stores book details with references to authors and publishers
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    publication_year YEAR,
    author_id INT NOT NULL,
    publisher_id INT NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE,
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id) ON DELETE CASCADE
);

-- Table: members
-- Stores library members information
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    join_date DATE DEFAULT (CURRENT_DATE)
);

-- Table: loans
-- Tracks book loans with relationships to members and books
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    CONSTRAINT chk_due_date CHECK (due_date > loan_date)
);

-- Optional: Insert sample data
INSERT INTO authors (first_name, last_name, birth_date, country) VALUES
('George', 'Orwell', '1903-06-25', 'United Kingdom'),
('Harper', 'Lee', '1926-04-28', 'United States');

INSERT INTO publishers (name, address, phone) VALUES
('Penguin Books', '123 Penguin Ave, London', '+44-20-7946-0958'),
('J.B. Lippincott & Co.', '123 Book St, Philadelphia', '+1-215-555-0134');

INSERT INTO books (title, isbn, publication_year, author_id, publisher_id) VALUES
('1984', '9780451524935', 1949, 1, 1),
('To Kill a Mockingbird', '9780061120084', 1960, 2, 2);

INSERT INTO members (first_name, last_name, email, phone) VALUES
('Alice', 'Njoki', 'alice.njoki@email.com', '+254-724-810-546'),
('Keziah', 'Reba', 'keziah.reba@email.com', '+254-700-010-546');

INSERT INTO loans (book_id, member_id, loan_date, due_date) VALUES
(1, 1, '2025-09-01', '2025-10-15'),
(2, 2, '2025-09-02', '2023-10-16');