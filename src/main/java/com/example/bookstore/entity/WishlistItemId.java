package com.example.bookstore.entity;

import lombok.*;
import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class WishlistItemId implements Serializable {
    private Integer userId;
    private Integer bookId;
}
