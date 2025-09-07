package com.example.bookstore.dto;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import com.fasterxml.jackson.annotation.JsonProperty;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProvinceDto {
    @JsonProperty("code")
    private int code;

    @JsonProperty("name")
    private String name;

    @JsonProperty("division_type")
    private String divisionType;

    @JsonProperty("codename")
    private String codename;

    @JsonProperty("phone_code")
    private int phoneCode;

    // Backward compatibility
    public String getProvince_code() {
        return String.valueOf(code);
    }

    public void setProvince_code(String provinceCode) {
        this.code = Integer.parseInt(provinceCode);
    }
}
