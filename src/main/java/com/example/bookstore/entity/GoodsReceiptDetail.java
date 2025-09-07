package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Entity
@Table(name = "GoodsReceiptDetails")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GoodsReceiptDetail {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "receipt_detail_id")
    private Integer receiptDetailId;

    @ManyToOne
    @JoinColumn(name = "receipt_id", nullable = false)
    private GoodsReceipt goodsReceipt;

    @ManyToOne
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;

    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    @Column(name = "cost_price", nullable = false, precision = 10, scale = 2)
    private BigDecimal costPrice;

    // Helper methods for backward compatibility
    @Transient
    public Integer getId() {
        return receiptDetailId;
    }

    @Transient
    public void setId(Integer id) {
        this.receiptDetailId = id;
    }

    @Transient
    public GoodsReceipt getPhieuNhap() {
        return goodsReceipt;
    }

    @Transient
    public void setPhieuNhap(GoodsReceipt phieuNhap) {
        this.goodsReceipt = phieuNhap;
    }

    @Transient
    public String getTenSanPham() {
        return book != null ? book.getTitle() : null;
    }

    @Transient
    public Integer getSoLuong() {
        return quantity;
    }

    @Transient
    public void setSoLuong(Integer soLuong) {
        this.quantity = soLuong;
    }

    @Transient
    public BigDecimal getGiaNhap() {
        return costPrice;
    }

    @Transient
    public void setGiaNhap(BigDecimal giaNhap) {
        this.costPrice = giaNhap;
    }
}
