package com.example.bookstore.entity;

import lombok.*;
import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class CartItemEntityId implements Serializable {
    private Integer userId;
    private Integer bookId;
}
