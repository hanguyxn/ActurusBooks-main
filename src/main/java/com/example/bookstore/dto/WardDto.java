package com.example.bookstore.dto;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import com.fasterxml.jackson.annotation.JsonProperty;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class WardDto {
    @JsonProperty("code")
    private int code;

    @JsonProperty("name")
    private String name;

    @JsonProperty("division_type")
    private String divisionType;

    @JsonProperty("codename")
    private String codename;

    @JsonProperty("province_code")
    private int provinceCode;

    // Backward compatibility methods
    public String getWard_code() {
        return String.valueOf(code);
    }

    public void setWard_code(String wardCode) {
        this.code = Integer.parseInt(wardCode);
    }

    public String getWard_name() {
        return name;
    }

    public void setWard_name(String wardName) {
        this.name = wardName;
    }

    public String getProvince_code() {
        return String.valueOf(provinceCode);
    }

    public void setProvince_code(String provinceCode) {
        this.provinceCode = Integer.parseInt(provinceCode);
    }
}
