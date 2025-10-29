CREATE TABLE category (

    category_id SERIAL PRIMARY KEY,

    category_name VARCHAR(100) NOT NULL UNIQUE,

    description TEXT

);



CREATE TABLE author (

    author_id SERIAL PRIMARY KEY,

    full_name VARCHAR(150) NOT NULL,

    bio TEXT

);



CREATE TABLE book (

    book_id SERIAL PRIMARY KEY,

    book_name VARCHAR(255) NOT NULL,

    publication_year INTEGER,

    inventory_quantity INTEGER NOT NULL CHECK (inventory_quantity >= 0),

    category_id INTEGER NOT NULL,

    FOREIGN KEY (category_id) REFERENCES category(category_id)

);



CREATE TABLE book_author (

    book_id INTEGER NOT NULL,

    author_id INTEGER NOT NULL,

    PRIMARY KEY (book_id, author_id),

    FOREIGN KEY (book_id) REFERENCES book(book_id) ON DELETE CASCADE,

    FOREIGN KEY (author_id) REFERENCES author(author_id) ON DELETE CASCADE

);



CREATE TABLE member (

    member_id SERIAL PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,

    dob DATE,

    address VARCHAR(255),

    phone_number VARCHAR(15) UNIQUE,

    email VARCHAR(100) UNIQUE,

    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,

    status BOOLEAN NOT NULL DEFAULT TRUE

);



CREATE TABLE borrowing (

    borrowing_id SERIAL PRIMARY KEY,

    member_id INTEGER NOT NULL,

    borrow_date DATE NOT NULL DEFAULT CURRENT_DATE,

    due_date DATE NOT NULL,

    return_date DATE,

    FOREIGN KEY (member_id) REFERENCES member(member_id)

);



CREATE TABLE borrowing_detail (

    borrowing_detail_id SERIAL PRIMARY KEY,

    borrowing_id INTEGER NOT NULL,

    book_id INTEGER NOT NULL,

    fine_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00 CHECK (fine_amount >= 0),

    FOREIGN KEY (borrowing_id) REFERENCES borrowing(borrowing_id) ON DELETE CASCADE,

    FOREIGN KEY (book_id) REFERENCES book(book_id),

    -- A book can only be borrowed once in the same voucher

    UNIQUE (borrowing_id, book_id)

);