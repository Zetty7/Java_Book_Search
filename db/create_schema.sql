

CREATE TABLE books (
	book_id SERIAL PRIMARY KEY,
	title TEXT NOT NULL,
	rating NUMERIC(4,2),
	description TEXT NOT NULL,
	language TEXT,
	isbn VARCHAR(32),
	book_format TEXT,
	edition TEXT,
	pages INTEGER,
	publisher TEXT,
	publish_date DATE,
	first_publish_date DATE,
	liked_percent NUMERIC(5,2),
	price NUMERIC(10,2)
);

--Create the authors table

CREATE TABLE authors (
	author_id SERIAL PRIMARY KEY,
	name TEXT NOT NULL UNIQUE
);

--Create the books_authors table

CREATE TABLE IF NOT EXISTS books_authors (
	book_id BIGINT NOT NULL,
	author_id BIGINT NOT NULL,
	author_order INTEGER DEFAULT 1,
	PRIMARY KEY (book_id, author_id),
	FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
	FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);