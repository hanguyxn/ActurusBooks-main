package com.example.bookstore.service;

import com.example.bookstore.dto.ProvinceDto;
import com.example.bookstore.dto.WardDto;
import com.example.bookstore.dto.SearchResultDto;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.JsonNode;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.List;
import java.util.ArrayList;

@Service
public class AddressApiService {

    private static final String BASE_URL = "https://provinces.open-api.vn/api/v2";

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private ObjectMapper objectMapper;

    /**
     * Lấy danh sách tất cả tỉnh/thành phố
     */
    public List<ProvinceDto> getAllProvinces() {
        try {
            String response = restTemplate.getForObject(BASE_URL + "/p", String.class);
            return objectMapper.readValue(response, new TypeReference<List<ProvinceDto>>() {
            });
        } catch (Exception e) {
            throw new RuntimeException("Lỗi khi lấy danh sách tỉnh/thành phố: " + e.getMessage(), e);
        }
    }

    /**
     * Lấy danh sách phường/xã theo mã tỉnh/thành phố (API v2 chỉ có tỉnh và xã)
     */
    public List<WardDto> getWardsByProvinceCode(String provinceCode) {
        try {
            String url = BASE_URL + "/p/" + provinceCode + "?depth=2";
            String response = restTemplate.getForObject(url, String.class);

            // Parse the response to extract wards from the province object
            JsonNode provinceNode = objectMapper.readTree(response);
            JsonNode wardsNode = provinceNode.get("wards");

            List<WardDto> wards = new ArrayList<>();
            if (wardsNode != null && wardsNode.isArray()) {
                for (JsonNode wardNode : wardsNode) {
                    WardDto ward = new WardDto();
                    ward.setCode(wardNode.get("code").asInt());
                    ward.setName(wardNode.get("name").asText());
                    ward.setDivisionType(wardNode.get("division_type").asText());
                    ward.setCodename(wardNode.get("codename").asText());
                    ward.setProvinceCode(wardNode.get("province_code").asInt());
                    wards.add(ward);
                }
            }

            return wards;
        } catch (Exception e) {
            throw new RuntimeException("Lỗi khi lấy danh sách phường/xã: " + e.getMessage(), e);
        }
    }

    /**
     * Lấy danh sách phường/xã theo mã tỉnh/thành phố (backward compatibility)
     */
    public List<WardDto> getDistrictsByProvinceCode(String provinceCode) {
        // Redirect to the new method name for API v2
        return getWardsByProvinceCode(provinceCode);
    }

    /**
     * Tìm kiếm tỉnh/thành hoặc phường/xã theo từ khóa (API v2)
     */
    public List<SearchResultDto> searchAddress(String keyword) {
        try {
            String url = BASE_URL + "/p/search/?q=" + keyword;
            String response = restTemplate.getForObject(url, String.class);
            return objectMapper.readValue(response, new TypeReference<List<SearchResultDto>>() {
            });
        } catch (Exception e) {
            throw new RuntimeException("Lỗi khi tìm kiếm địa chỉ: " + e.getMessage(), e);
        }
    }
}
