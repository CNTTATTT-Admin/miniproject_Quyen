package com.devteria.post.service;

import com.devteria.post.dto.response.PageResponse;
import com.devteria.post.dto.response.PostResponse;
import com.devteria.post.entity.Post;
import com.devteria.post.entity.Privacy;
import com.devteria.post.mapper.PostMapper;
import com.devteria.post.repository.PostRepository;
import com.devteria.post.repository.httpclient.FileClient;
import com.devteria.post.repository.httpclient.OtoClient;
import com.devteria.post.repository.httpclient.ProfileClient;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.io.ByteArrayResource;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.domain.Pageable;
import org.springframework.http.*;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class PostService {
        PostRepository postRepository;
        OtoClient  otoClient;
        FileClient  fileClient;
        ProfileClient profileClient;
        PostMapper postMapper;
        TimeAgo timeAgo;
        NavigationPythonService  navigationPythonService;

        private final  String PYTHON_API_BASE = "http://127.0.0.1:8000";

        public  PostResponse create(String context, Privacy privacy, MultipartFile file) throws IOException {
            var authentication = SecurityContextHolder.getContext().getAuthentication();
            Long id = otoClient.getUserId(authentication.getName());
            var response = fileClient.uploadMedia(file);

            Post post = Post.builder()
                    .usersId(id)
                    .context(context)
                    .mediaUrl(response.getResult().getUrl())
                    .createdAt(LocalDateTime.now())
                    .modifiedDate(LocalDateTime.now())
                    .privacy(privacy)
                    .build();
            postRepository.save(post);

            String pythonResponse = navigationPythonService.sendVector(post.getId(), file,null);
            System.out.println("Python response: " + pythonResponse);
            return  postMapper.toPostResponse(post);
        }

    public String searchImageProducts(MultipartFile file, int k) throws IOException {
        // Tạo ByteArrayResource từ file upload
        ByteArrayResource fileResource = new ByteArrayResource(file.getBytes()) {
            @Override
            public String getFilename() {
                return file.getOriginalFilename();
            }
        };

        // Tạo body multipart
        MultiValueMap<String, Object> body = new LinkedMultiValueMap<>();
        body.add("file", fileResource);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.MULTIPART_FORM_DATA);

        HttpEntity<MultiValueMap<String, Object>> requestEntity = new HttpEntity<>(body, headers);

        // URL đến service Python (thêm query param k)
        String url = PYTHON_API_BASE + "/search_image_product?k=" + k;

        // Gọi RestTemplate
        RestTemplate restTemplate = new RestTemplate();
        ResponseEntity<String> responseEntity = restTemplate.postForEntity(url, requestEntity, String.class);

        return responseEntity.getBody();
    }


    public PageResponse<PostResponse> getAll(int page, int size){
            Sort sort  = Sort.by(Sort.Direction.DESC, "createdAt");
            Pageable pageable = PageRequest.of(page -1, size, sort);
            var pageData = postRepository.findAll(pageable);

            return  PageResponse.<PostResponse>builder()
                    .currentPage(page)
                    .pageSize(pageData.getSize())
                    .totalPages(pageData.getTotalPages())
                    .totalElements(pageData.getTotalElements())
                    .data(pageData.getContent().stream().map(post -> {
                        PostResponse response = postMapper.toPostResponse(post);
                        var profile = profileClient.getProfileById(response.getUsersId());
                        response.setFirstname(profile.getResult().getFirstname());
                        response.setLastname(profile.getResult().getLastname());
                        response.setAvatar(profile.getResult().getAvatar());
                        response.setTimeAgo(timeAgo.formatTimeAgo(response.getCreatedAt()));
                        return  response;
                    }).collect(Collectors.toList()))
                    .build();
        }

}
