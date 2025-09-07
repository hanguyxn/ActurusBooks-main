package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.util.Set;

@Entity
@Table(name = "Categories")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Category {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "category_id")
    private Integer categoryId;

    @Column(name = "category_name", nullable = false, length = 255)
    private String categoryName;

    @Column(name = "description", columnDefinition = "nvarchar(max)")
    private String description;

    @ManyToOne
    @JoinColumn(name = "parent_category_id")
    private Category parentCategory;

    @Column(name = "is_active")
    private Boolean isActive;

    // Many-to-many relationship with Books
    @ManyToMany(mappedBy = "categories", fetch = FetchType.LAZY)
    private Set<Book> books;

    // Helper methods for backward compatibility
    @Transient
    public String getTen() {
        return categoryName;
    }

    @Transient
    public void setTen(String categoryName) {
        this.categoryName = categoryName;
    }

    @PrePersist
    public void prePersist() {
        if (isActive == null) {
            isActive = true;
        }
    }
}
