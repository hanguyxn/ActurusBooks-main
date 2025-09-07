package com.example.bookstore.repository;

import com.example.bookstore.entity.ViewHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ViewHistoryRepository extends JpaRepository<ViewHistory, Integer> {

    @Query("SELECT v FROM ViewHistory v WHERE v.user.userId = :userId ORDER BY v.viewedAt DESC")
    List<ViewHistory> findByUserIdOrderByViewedAtDesc(@Param("userId") Integer userId);

    @Query("SELECT v FROM ViewHistory v WHERE v.user.userId = :userId AND v.book.bookId = :bookId")
    ViewHistory findByUserIdAndBookId(@Param("userId") Integer userId, @Param("bookId") Integer bookId);
}
