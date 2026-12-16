CREATE TABLE Authors (
    author_id SERIAL PRIMARY KEY,
    surname VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    patronymic VARCHAR(50),
    birth_date DATE NOT NULL,
    nationality VARCHAR(50) NOT NULL,
    occupation VARCHAR(100) NOT NULL
);

CREATE TABLE Books (
    book_id SERIAL PRIMARY KEY,
    author_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    publication_year INTEGER NOT NULL
        CHECK (publication_year > 0),
    page_count INTEGER NOT NULL
        CHECK (page_count > 0),
    publisher VARCHAR(100) NOT NULL,
    CONSTRAINT fk_books_authors
        FOREIGN KEY (author_id)
        REFERENCES Authors(author_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);