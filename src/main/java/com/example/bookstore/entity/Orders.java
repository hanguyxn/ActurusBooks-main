package com.example.bookstore.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "Orders")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Orders {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "order_id")
    private Integer orderId;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "order_date", nullable = false)
    private LocalDateTime orderDate;

    @Column(name = "shipping_address", nullable = false, length = 500)
    private String shippingAddress;

    @Column(name = "shipping_phone", nullable = false, length = 15)
    private String shippingPhone;

    @Column(name = "payment_method", nullable = false, length = 50)
    private String paymentMethod;

    @Column(name = "status", nullable = false, length = 50)
    private String status;

    @Column(name = "payment_status", nullable = false, length = 50)
    private String paymentStatus;

    @Column(name = "subtotal", nullable = false, precision = 10, scale = 2)
    private BigDecimal subtotal;

    @Column(name = "shipping_fee", nullable = false, precision = 10, scale = 2)
    private BigDecimal shippingFee;

    @Column(name = "discount_amount", nullable = false, precision = 10, scale = 2)
    private BigDecimal discountAmount;

    @Column(name = "total_amount", nullable = false, precision = 10, scale = 2)
    private BigDecimal totalAmount;

    @ManyToOne
    @JoinColumn(name = "discount_id")
    private Discount discount;

    @OneToMany(mappedBy = "order", fetch = FetchType.LAZY)
    @JsonManagedReference
    private List<OrderDetail> orderItems;

    // Helper methods for backward compatibility
    @Transient
    public Integer getOrder_id() {
        return orderId;
    }

    @Transient
    public void setOrder_id(Integer orderId) {
        this.orderId = orderId;
    }

    @Transient
    public LocalDateTime getOrder_date() {
        return orderDate;
    }

    @Transient
    public void setOrder_date(LocalDateTime orderDate) {
        this.orderDate = orderDate;
    }

    @Transient
    public BigDecimal getTotal_amount() {
        return totalAmount;
    }

    @Transient
    public void setTotal_amount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    // Legacy fields mapping
    @Transient
    public String getPhone() {
        return shippingPhone;
    }

    @Transient
    public void setPhone(String phone) {
        this.shippingPhone = phone;
    }

    @Transient
    public String getAddress() {
        return shippingAddress;
    }

    @Transient
    public void setAddress(String address) {
        this.shippingAddress = address;
    }

    @Transient
    public String getPayment_method() {
        return paymentMethod;
    }

    @Transient
    public void setPayment_method(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    @Transient
    public String getPayment_status() {
        return paymentStatus;
    }

    @Transient
    public void setPayment_status(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    @Transient
    public String getDiscount_code() {
        return discount != null ? discount.getCode() : null;
    }

    @Transient
    public void setDiscount_code(String discountCode) {
        // This is handled through the discount relationship
        // This method exists for backward compatibility but is a no-op
    }

    @Transient
    public Double getDiscount_percentage() {
        return discount != null ? discount.getDiscountPercentage().doubleValue() : null;
    }

    @Transient
    public void setDiscount_percentage(Double percentage) {
        // This is handled through the discount relationship
        // This method exists for backward compatibility but is a no-op
    }

    @Transient
    public String getShipping_method() {
        // NewDb doesn't have shipping_method field - returning default
        return "Tiêu chuẩn";
    }

    @Transient
    public void setShipping_method(String shippingMethod) {
        // NewDb doesn't have shipping_method field
        // This method exists for backward compatibility but is a no-op
    }

    @Transient
    public String getInvoice_number() {
        // Generate invoice number from order ID since NewDb doesn't have invoice_number
        // field
        return "INV" + String.format("%08d", orderId);
    }

    @Transient
    public void setInvoice_number(String invoiceNumber) {
        // NewDb doesn't have invoice_number field
        // This method exists for backward compatibility but is a no-op
    }

    @Transient
    public BigDecimal getDiscount_amount() {
        return discountAmount;
    }

    @Transient
    public void setDiscount_amount(BigDecimal discountAmount) {
        this.discountAmount = discountAmount;
    }

    @Transient
    public BigDecimal getShipping_fee() {
        return shippingFee;
    }

    @Transient
    public void setShipping_fee(BigDecimal shippingFee) {
        this.shippingFee = shippingFee;
    }

    // Helper camelCase getters for templates expecting order.orderDate /
    // totalAmount
    @Transient
    public LocalDateTime getOrderDate() {
        return orderDate;
    }

    @Transient
    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    @PrePersist
    public void prePersist() {
        if (orderDate == null) {
            orderDate = LocalDateTime.now();
        }
        if (status == null) {
            status = "PENDING";
        }
        if (paymentStatus == null) {
            paymentStatus = "UNPAID";
        }
        if (shippingFee == null) {
            shippingFee = BigDecimal.ZERO;
        }
        if (discountAmount == null) {
            discountAmount = BigDecimal.ZERO;
        }
    }
}
