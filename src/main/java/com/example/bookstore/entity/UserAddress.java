package com.example.bookstore.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "UserAddresses")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserAddress {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "address_id")
    private Integer addressId;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(name = "full_name", nullable = false, length = 255)
    private String fullName;

    @Column(name = "phone", nullable = false, length = 20)
    private String phone;

    @Column(name = "province_name", nullable = false, length = 255)
    private String provinceName;

    @Column(name = "district_name", nullable = false, length = 255)
    private String districtName;

    @Column(name = "ward_name", nullable = false, length = 255)
    private String wardName;

    @Column(name = "street_address", nullable = false, length = 500)
    private String streetAddress; // Số nhà, tên đường

    @Column(name = "is_default")
    private Boolean isDefault;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    // Helper methods for backward compatibility
    @Transient
    public Integer getAddress_id() {
        return addressId;
    }

    @Transient
    public void setAddress_id(Integer addressId) {
        this.addressId = addressId;
    }

    // Helper method to get full address
    @Transient
    public String getFullAddress() {
        StringBuilder fullAddress = new StringBuilder();
        if (streetAddress != null && !streetAddress.trim().isEmpty()) {
            fullAddress.append(streetAddress).append(", ");
        }
        if (wardName != null && !wardName.trim().isEmpty()) {
            fullAddress.append(wardName).append(", ");
        }
        if (districtName != null && !districtName.trim().isEmpty()) {
            fullAddress.append(districtName).append(", ");
        }
        if (provinceName != null && !provinceName.trim().isEmpty()) {
            fullAddress.append(provinceName);
        }
        return fullAddress.toString().replaceAll(", $", ""); // Remove trailing comma and space
    }

    @PrePersist
    public void prePersist() {
        if (isDefault == null) {
            isDefault = false;
        }
        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }
        if (updatedAt == null) {
            updatedAt = LocalDateTime.now();
        }
    }

    @PreUpdate
    public void preUpdate() {
        updatedAt = LocalDateTime.now();
    }
}
