-- data.sql
-- Populate authors
INSERT INTO author (id, name, bio) VALUES (1, 'J.K. Rowling', 'British author, best known for the Harry Potter series.');
INSERT INTO author (id, name, bio) VALUES (2, 'George R.R. Martin', 'American novelist and short story writer in the fantasy, horror, and science fiction genres.');
INSERT INTO author (id, name, bio) VALUES (3, 'J.R.R. Tolkien', 'English writer, poet, philologist, and academic, best known as the author of the high fantasy works The Hobbit and The Lord of the Rings.');
INSERT INTO author (id, name, bio) VALUES (4, 'Stephen King', 'American author of horror, supernatural fiction, suspense, crime, science-fiction, and fantasy novels.');
INSERT INTO author (id, name, bio) VALUES (5, 'Agatha Christie', 'English writer known for her 66 detective novels and 14 short story collections.');
INSERT INTO author (id, name, bio) VALUES (6, 'Isaac Asimov', 'American writer and professor of biochemistry at Boston University. He was known for his works of science fiction and popular science.');
INSERT INTO author (id, name, bio) VALUES (7, 'Jane Austen', 'English novelist known primarily for her six major novels, which interpret, critique and comment upon the British landed gentry at the end of the 18th century.');
INSERT INTO author (id, name, bio) VALUES (8, 'Mark Twain', 'American writer, humorist, entrepreneur, publisher, and lecturer.');
INSERT INTO author (id, name, bio) VALUES (9, 'Charles Dickens', 'English writer and social critic. He created some of the world''s best-known fictional characters.');
INSERT INTO author (id, name, bio) VALUES (10, 'F. Scott Fitzgerald', 'American novelist, essayist, and short story writer. He is best known for his novels depicting the flamboyance and excess of the Jazz Age.');

-- Populate books
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (1, 'Harry Potter and the Sorcerer''s Stone', 'Fantasy', 1997, 1);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (2, 'A Game of Thrones', 'Fantasy', 1996, 2);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (3, 'The Fellowship of the Ring', 'Fantasy', 1954, 3);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (4, 'The Shining', 'Horror', 1977, 4);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (5, 'Murder on the Orient Express', 'Mystery', 1934, 5);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (6, 'Foundation', 'Science Fiction', 1951, 6);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (7, 'Pride and Prejudice', 'Romance', 1813, 7);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (8, 'The Adventures of Tom Sawyer', 'Adventure', 1876, 8);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (9, 'A Tale of Two Cities', 'Historical Fiction', 1859, 9);
INSERT INTO book (id, title, genre, publication_year, author_id) VALUES (10, 'The Great Gatsby', 'Tragedy', 1925, 10);
