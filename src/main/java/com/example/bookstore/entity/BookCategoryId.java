package com.example.bookstore.entity;

import lombok.*;
import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BookCategoryId implements Serializable {
    private Integer bookId;
    private Integer categoryId;
}
