package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;
import java.io.Serializable;

@Entity
@Table(name = "CartItems")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@IdClass(CartItemEntityId.class)
public class CartItemEntity implements Serializable {

    @Id
    @Column(name = "user_id")
    private Integer userId;

    @Id
    @Column(name = "book_id")
    private Integer bookId;

    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    @Column(name = "added_at")
    private LocalDateTime addedAt;

    @ManyToOne
    @JoinColumn(name = "user_id", insertable = false, updatable = false)
    private User user;

    @ManyToOne
    @JoinColumn(name = "book_id", insertable = false, updatable = false)
    private Book book;

    @PrePersist
    public void prePersist() {
        if (quantity == null) {
            quantity = 1;
        }
        if (addedAt == null) {
            addedAt = LocalDateTime.now();
        }
    }

    // Helper methods for backward compatibility
    @Transient
    public Integer getCart_id() {
        return userId * 10000 + bookId; // Fake cart_id for compatibility
    }

    @Transient
    public Integer getUser_id() {
        return userId;
    }

    @Transient
    public void setUser_id(Integer userId) {
        this.userId = userId;
    }

    @Transient
    public Integer getBook_id() {
        return bookId;
    }

    @Transient
    public void setBook_id(Integer bookId) {
        this.bookId = bookId;
    }
}
