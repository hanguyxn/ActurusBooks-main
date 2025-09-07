package com.example.bookstore.repository;

import com.example.bookstore.entity.CartItemEntity;
import com.example.bookstore.entity.CartItemEntityId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CartItemRepository extends JpaRepository<CartItemEntity, CartItemEntityId> {

    @Query("SELECT c FROM CartItemEntity c WHERE c.userId = :userId")
    List<CartItemEntity> findByUserId(@Param("userId") Integer userId);

    @Query("SELECT c FROM CartItemEntity c WHERE c.userId = :userId AND c.bookId = :bookId")
    CartItemEntity findByUserIdAndBookId(@Param("userId") Integer userId, @Param("bookId") Integer bookId);

    @Query("DELETE FROM CartItemEntity c WHERE c.userId = :userId")
    void deleteByUserId(@Param("userId") Integer userId);

    @Query("DELETE FROM CartItemEntity c WHERE c.userId = :userId AND c.bookId = :bookId")
    void deleteByUserIdAndBookId(@Param("userId") Integer userId, @Param("bookId") Integer bookId);
}
