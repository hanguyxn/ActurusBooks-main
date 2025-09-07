package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.io.Serializable;

@Entity
@Table(name = "BookCategories")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@IdClass(BookCategoryId.class)
public class BookCategory implements Serializable {

    @Id
    @Column(name = "book_id")
    private Integer bookId;

    @Id
    @Column(name = "category_id")
    private Integer categoryId;

    @ManyToOne
    @JoinColumn(name = "book_id", insertable = false, updatable = false)
    private Book book;

    @ManyToOne
    @JoinColumn(name = "category_id", insertable = false, updatable = false)
    private Category category;
}
