package com.example.bookstore.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;

@Entity
@Table(name = "OrderDetails")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OrderDetail {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "order_detail_id")
    private Integer id;

    @ManyToOne
    @JoinColumn(name = "order_id", nullable = false)
    @JsonBackReference
    private Orders order;

    @Column(name = "book_id", nullable = false)
    private Integer bookId;

    // Bi-directional association (read-only) to get book title in views
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "book_id", insertable = false, updatable = false)
    @ToString.Exclude
    @EqualsAndHashCode.Exclude
    private Book book;

    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    @Column(name = "price_at_purchase", nullable = false, precision = 10, scale = 2)
    private BigDecimal priceAtPurchase;

    // Helper methods for backward compatibility
    @Transient
    public BigDecimal getPrice() {
        return priceAtPurchase;
    }

    @Transient
    public void setPrice(BigDecimal price) {
        this.priceAtPurchase = price;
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
    public Integer getOrder_detail_id() {
        return id;
    }

    @Transient
    public void setOrder_detail_id(Integer id) {
        this.id = id;
    }

    // Tính tổng tiền cho từng chi tiết
    public BigDecimal getSubTotal() {
        if (priceAtPurchase != null && quantity != null) {
            return priceAtPurchase.multiply(BigDecimal.valueOf(quantity));
        }
        return BigDecimal.ZERO;
    }

    // Helper for Thymeleaf: detail.bookTitle
    @Transient
    public String getBookTitle() {
        if (book != null && book.getTitle() != null) {
            return book.getTitle();
        }
        return "Book #" + (bookId != null ? bookId : "?");
    }

    @Transient
    public String getBook_title() {
        return getBookTitle();
    }
}
