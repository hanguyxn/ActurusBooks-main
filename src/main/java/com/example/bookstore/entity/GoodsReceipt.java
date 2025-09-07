package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "GoodsReceipts")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GoodsReceipt {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "receipt_id")
    private Integer receiptId;

    @ManyToOne
    @JoinColumn(name = "supplier_id", nullable = false)
    private Supplier supplier;

    @Column(name = "receipt_date")
    private LocalDateTime receiptDate;

    @Column(name = "total_amount", precision = 12, scale = 2)
    private BigDecimal totalAmount;

    @Column(name = "notes", length = 255)
    private String notes;

    // Helper methods for backward compatibility
    @Transient
    public Integer getId() {
        return receiptId;
    }

    @Transient
    public void setId(Integer id) {
        this.receiptId = id;
    }

    @Transient
    public String getMaPhieuNhap() {
        return "GR" + String.format("%06d", receiptId != null ? receiptId : 0);
    }

    @Transient
    public LocalDateTime getNgayNhap() {
        return receiptDate;
    }

    @Transient
    public void setNgayNhap(LocalDateTime ngayNhap) {
        this.receiptDate = ngayNhap;
    }

    @Transient
    public String getNhaCungCap() {
        return supplier != null ? supplier.getSupplierName() : null;
    }

    @Transient
    public BigDecimal getTongTien() {
        return totalAmount;
    }

    @Transient
    public void setTongTien(BigDecimal tongTien) {
        this.totalAmount = tongTien;
    }

    @Transient
    public String getGhiChu() {
        return notes;
    }

    @Transient
    public void setGhiChu(String ghiChu) {
        this.notes = ghiChu;
    }

    @PrePersist
    public void prePersist() {
        if (receiptDate == null) {
            receiptDate = LocalDateTime.now();
        }
    }
}
