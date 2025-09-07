package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.Builder;

import java.time.LocalDateTime;

@Entity
@Table(name = "Notifications")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Notification {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "notification_id")
    private Integer notificationId;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "title", nullable = false, length = 200)
    private String title;

    @Lob
    @Column(name = "content", nullable = false)
    private String content;

    @Column(name = "is_read", nullable = false)
    private Boolean isRead;

    @Column(name = "sent_date", nullable = false)
    private LocalDateTime sentDate;

    // Helper methods for backward compatibility
    @Transient
    public String getRecipient() {
        return user != null ? user.getUsername() : null;
    }

    @Transient
    public void setRecipient(String recipient) {
        // This is for backward compatibility, actual user assignment should be done via
        // setUser()
    }

    @PrePersist
    public void preInsert() {
        if (sentDate == null) {
            sentDate = LocalDateTime.now();
        }
        if (isRead == null) {
            isRead = false;
        }
    }
}
