package com.example.bookstore.repository;

import com.example.bookstore.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CategoryRepository extends JpaRepository<Category, Integer> {

    List<Category> findByIsActiveTrue();

    Category findByCategoryNameAndIsActiveTrue(String categoryName);

    // Backward compatibility methods
    @Query("SELECT c FROM Category c WHERE c.isActive = true")
    List<Category> findAllActive();
}