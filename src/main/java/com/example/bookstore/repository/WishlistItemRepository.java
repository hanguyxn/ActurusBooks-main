package com.example.bookstore.repository;

import com.example.bookstore.entity.WishlistItem;
import com.example.bookstore.entity.WishlistItemId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface WishlistItemRepository extends JpaRepository<WishlistItem, WishlistItemId> {

    @Query("SELECT w FROM WishlistItem w WHERE w.userId = :userId ORDER BY w.addedAt DESC")
    List<WishlistItem> findByUserIdOrderByAddedAtDesc(@Param("userId") Integer userId);

    @Query("SELECT w FROM WishlistItem w WHERE w.userId = :userId AND w.bookId = :bookId")
    Optional<WishlistItem> findByUserIdAndBookId(@Param("userId") Integer userId, @Param("bookId") Integer bookId);

    @Query("SELECT CASE WHEN COUNT(w) > 0 THEN true ELSE false END FROM WishlistItem w WHERE w.userId = :userId AND w.bookId = :bookId")
    boolean existsByUserIdAndBookId(@Param("userId") Integer userId, @Param("bookId") Integer bookId);

    @Modifying
    @Query("DELETE FROM WishlistItem w WHERE w.userId = :userId AND w.bookId = :bookId")
    void deleteByUserIdAndBookId(@Param("userId") Integer userId, @Param("bookId") Integer bookId);

    @Modifying
    @Query("DELETE FROM WishlistItem w WHERE w.userId = :userId")
    void deleteByUserId(@Param("userId") Integer userId);

    @Query("SELECT COUNT(w) FROM WishlistItem w WHERE w.userId = :userId")
    long countByUserId(@Param("userId") Integer userId);
}
