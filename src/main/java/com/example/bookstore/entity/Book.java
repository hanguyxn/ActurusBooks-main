package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Set;

@Entity
@Table(name = "Books")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Book {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "book_id")
    private Integer bookId;

    @Column(name = "title", nullable = false, length = 200)
    private String title;

    @Column(name = "description", columnDefinition = "nvarchar(max)")
    private String description;

    @Column(name = "price", nullable = false, precision = 10, scale = 2)
    private BigDecimal price;

    @Column(name = "stock", nullable = false)
    private Integer stock;

    @Column(name = "sold_count", nullable = false)
    private Integer soldCount;

    @Column(name = "image_url", length = 500)
    private String imageUrl;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    // Many-to-many relationship with Categories
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name = "BookCategories", joinColumns = @JoinColumn(name = "book_id"), inverseJoinColumns = @JoinColumn(name = "category_id"))
    private Set<Category> categories;

    // Helper methods for backward compatibility
    @Transient
    public String getCategory() {
        if (categories != null && !categories.isEmpty()) {
            return categories.iterator().next().getCategoryName();
        }
        return null;
    }

    @Transient
    public void setCategory(String categoryName) {
        // For backward compatibility - this method is a no-op
        // Categories should be managed through the categories Set
        // This method exists only to prevent compilation errors
    }

    @Transient
    public Double getPriceDouble() {
        return price != null ? price.doubleValue() : null;
    }

    @Transient
    public void setPriceDouble(Double price) {
        this.price = price != null ? BigDecimal.valueOf(price) : null;
    }

    @Transient
    public Integer getSold() {
        return soldCount;
    }

    @Transient
    public void setSold(Integer sold) {
        this.soldCount = sold;
    }

    @PrePersist
    public void prePersist() {
        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }
        if (updatedAt == null) {
            updatedAt = LocalDateTime.now();
        }
        if (stock == null) {
            stock = 0;
        }
        if (soldCount == null) {
            soldCount = 0;
        }
    }

    @PreUpdate
    public void preUpdate() {
        updatedAt = LocalDateTime.now();
    }
}