package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "ViewHistory")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ViewHistory {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "history_id")
    private Integer historyId;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;

    @Column(name = "viewed_at", nullable = false)
    private LocalDateTime viewedAt;

    // Helper methods for backward compatibility
    @Transient
    public Integer getSaw_book_id() {
        return historyId;
    }

    @Transient
    public void setSaw_book_id(Integer historyId) {
        this.historyId = historyId;
    }

    @Transient
    public Integer getUser_id() {
        return user != null ? user.getUserId() : null;
    }

    @Transient
    public Integer getBook_id() {
        return book != null ? book.getBookId() : null;
    }

    @Transient
    public LocalDateTime getViewed_date() {
        return viewedAt;
    }

    @Transient
    public void setViewed_date(LocalDateTime viewedDate) {
        this.viewedAt = viewedDate;
    }

    @PrePersist
    public void prePersist() {
        if (viewedAt == null) {
            viewedAt = LocalDateTime.now();
        }
    }
}
