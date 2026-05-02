package com.example.library.repository;

import com.example.library.model.Author;
import com.example.library.model.Book;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
public class BookRepositoryTest {

    @Autowired
    private TestEntityManager entityManager;

    @Autowired
    private BookRepository bookRepository;

    @Test
    public void testFindAllBooksWithAuthors() {
        // Arrange
        Author author = new Author("New Author", "Bio");
        entityManager.persist(author);

        Book book1 = new Book("Book 1", "Genre 1", 2000, author);
        Book book2 = new Book("Book 2", "Genre 2", 2005, author);
        entityManager.persist(book1);
        entityManager.persist(book2);
        entityManager.flush();

        // Act
        List<Book> books = bookRepository.findAllBooksWithAuthors();

        // Assert
        // We might get more books since data.sql also runs on startup for tests unless disabled,
        // so we check if our books are contained in the result and their authors are fetched.
        assertThat(books).extracting(Book::getTitle).contains("Book 1", "Book 2");
        
        Book fetchedBook = books.stream().filter(b -> b.getTitle().equals("Book 1")).findFirst().orElse(null);
        assertThat(fetchedBook).isNotNull();
        assertThat(fetchedBook.getAuthor()).isNotNull();
        assertThat(fetchedBook.getAuthor().getName()).isEqualTo("New Author");
    }
}
