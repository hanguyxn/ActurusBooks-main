package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;
import java.io.Serializable;

@Entity
@Table(name = "[WishlistItems]")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@IdClass(WishlistItemId.class)
public class WishlistItem implements Serializable {

    @Id
    @Column(name = "user_id")
    private Integer userId;

    @Id
    @Column(name = "book_id")
    private Integer bookId;

    @Column(name = "added_at")
    private LocalDateTime addedAt;

    @ManyToOne
    @JoinColumn(name = "user_id", insertable = false, updatable = false)
    private User user;

    @ManyToOne
    @JoinColumn(name = "book_id", insertable = false, updatable = false)
    private Book book;

    // Helper methods for backward compatibility
    @Transient
    public Integer getId() {
        return userId * 10000 + bookId; // Fake id for compatibility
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

    @Transient
    public LocalDateTime getAddedDate() {
        return addedAt;
    }

    @Transient
    public void setAddedDate(LocalDateTime addedDate) {
        this.addedAt = addedDate;
    }

    @PrePersist
    public void prePersist() {
        if (addedAt == null) {
            addedAt = LocalDateTime.now();
        }
    }
}
