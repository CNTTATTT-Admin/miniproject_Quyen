package com.devteria.post.service;

import org.springframework.core.io.ByteArrayResource;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

@Service
public class NavigationPythonService {
    private final RestTemplate restTemplate = new RestTemplate();
    private final String defaultPythonApi = "http://127.0.0.1:8000/encode";

    public String sendVector(Long productId, MultipartFile file, String pythonApi) {
        try {
            // Gói file thành ByteArrayResource
            ByteArrayResource fileResource = new ByteArrayResource(file.getBytes()) {
                @Override
                public String getFilename() {
                    return file.getOriginalFilename();
                }
            };

            // body multipart
            MultiValueMap<String, Object> body = new LinkedMultiValueMap<>();
            if(productId!=null){
                body.add("product_id", productId);
            }

            body.add("file", fileResource);

            // headers
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.MULTIPART_FORM_DATA);

            HttpEntity<MultiValueMap<String, Object>> requestEntity = new HttpEntity<>(body, headers);
            String url = (pythonApi != null && !pythonApi.isBlank()) ? pythonApi : defaultPythonApi;

            // call Python API
            ResponseEntity<String> response = restTemplate.postForEntity(url, requestEntity, String.class);
            return response.getBody();

        } catch (Exception e) {
            System.err.println(" Lỗi khi gọi Python service: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}

