package com.example.bookstore.service;

import com.example.bookstore.entity.WishlistItem;
import com.example.bookstore.entity.User;
import com.example.bookstore.entity.Book;
import com.example.bookstore.repository.WishlistItemRepository;
import com.example.bookstore.repository.UserRepository;
import com.example.bookstore.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional
public class WishlistService {

    @Autowired
    private WishlistItemRepository wishlistItemRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private BookRepository bookRepository;

    public List<WishlistItem> getByUserId(Integer userId) {
        return wishlistItemRepository.findByUserIdOrderByAddedAtDesc(userId);
    }

    public boolean existsByUserIdAndBookId(Integer userId, Integer bookId) {
        return wishlistItemRepository.existsByUserIdAndBookId(userId, bookId);
    }

    public void addToWishlist(Integer userId, Integer bookId) {
        // Kiểm tra xem đã tồn tại chưa
        if (existsByUserIdAndBookId(userId, bookId)) {
            return;
        }

        User user = userRepository.findById(userId).orElse(null);
        Book book = bookRepository.findById(bookId).orElse(null);

        if (user != null && book != null) {
            WishlistItem wishlistItem = WishlistItem.builder()
                    .userId(userId)
                    .bookId(bookId)
                    .user(user)
                    .book(book)
                    .addedAt(LocalDateTime.now())
                    .build();
            wishlistItemRepository.save(wishlistItem);
        }
    }

    public void removeFromWishlist(Integer userId, Integer bookId) {
        wishlistItemRepository.deleteByUserIdAndBookId(userId, bookId);
    }

    public void clearWishlist(Integer userId) {
        wishlistItemRepository.deleteByUserId(userId);
    }

    public long countByUserId(Integer userId) {
        return wishlistItemRepository.countByUserId(userId);
    }
}
