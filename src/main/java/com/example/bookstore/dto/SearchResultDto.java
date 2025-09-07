package com.example.bookstore.dto;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Map;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SearchResultDto {
    @JsonProperty("code")
    private int code;

    @JsonProperty("name")
    private String name;

    @JsonProperty("matches")
    private Map<String, int[]> matches;

    @JsonProperty("score")
    private int score;

    // Backward compatibility
    public String getProvince_code() {
        return String.valueOf(code);
    }

    public String getWard_code() {
        return String.valueOf(code);
    }

    public String getWard_name() {
        return name;
    }

    public String getProvince_name() {
        return name;
    }
}
