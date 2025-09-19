# Library Management System Database

## Overview
This project implements a relational database for a library management system using MySQL. It includes tables for books, authors, publishers, members, and loans.

## Schema Design
- **authors**: Stores author details.
- **publishers**: Stores publisher details.
- **books**: Links books to authors and publishers.
- **members**: Stores library member information.
- **loans**: Tracks book loans with dates and constraints.

## Constraints
- Primary Keys (`author_id`, `publisher_id`, `book_id`, `member_id`, `loan_id`)
- Foreign Keys (e.g., `books.author_id` references `authors.author_id`)
- Unique Constraints (`books.isbn`, `publishers.name`, `members.email`)
- Check Constraint (`loans.due_date` must be after `loan_date`)

## How to Use
1. Run the `library_db.sql` script in MySQL.
2. The database `library_db` and all tables will be created.
3. Sample data is included for testing.

Created by [Vinceobrian] for [Power Learn Project/Database - Assignment ].