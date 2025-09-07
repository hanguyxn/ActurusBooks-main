package com.example.bookstore.repository;

import com.example.bookstore.entity.Book;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface BookRepository extends JpaRepository<Book, Integer> {
        List<Book> findTop4ByOrderByBookIdDesc();

        List<Book> findTop8ByOrderByBookIdDesc();

        // Filter by category using categories join
        @Query("SELECT DISTINCT b FROM Book b JOIN b.categories c WHERE LOWER(c.categoryName) LIKE LOWER(CONCAT('%', :category, '%'))")
        Page<Book> findByCategoryContainingIgnoreCase(@Param("category") String category, Pageable pageable);

        // Filter by price range
        @Query("SELECT b FROM Book b WHERE b.price BETWEEN :minPrice AND :maxPrice")
        Page<Book> findByPriceBetween(@Param("minPrice") Double minPrice, @Param("maxPrice") Double maxPrice,
                        Pageable pageable);

        // Filter by category and price range
        @Query("SELECT DISTINCT b FROM Book b JOIN b.categories c WHERE " +
                        "LOWER(c.categoryName) LIKE LOWER(CONCAT('%', :category, '%')) AND " +
                        "b.price BETWEEN :minPrice AND :maxPrice")
        Page<Book> findByCategoryContainingIgnoreCaseAndPriceBetween(@Param("category") String category,
                        @Param("minPrice") Double minPrice, @Param("maxPrice") Double maxPrice, Pageable pageable);

        // Custom query for advanced filtering
        @Query("SELECT DISTINCT b FROM Book b LEFT JOIN b.categories c WHERE " +
                        "(:category IS NULL OR :category = '' OR LOWER(c.categoryName) LIKE LOWER(CONCAT('%', :category, '%'))) AND "
                        +
                        "(:minPrice IS NULL OR b.price >= :minPrice) AND " +
                        "(:maxPrice IS NULL OR b.price <= :maxPrice)")
        Page<Book> findBooksWithFilters(@Param("category") String category,
                        @Param("minPrice") Double minPrice,
                        @Param("maxPrice") Double maxPrice,
                        Pageable pageable);
}
