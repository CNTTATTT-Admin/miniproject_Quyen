package com.example.search_history_service.service;

import com.example.search_history_service.dto.request.SearchHistoryRequest;
import com.example.search_history_service.dto.response.KeywordStat;
import com.example.search_history_service.dto.response.SearchHistoryResponse;
import com.example.search_history_service.entity.SearchHistory;
import com.example.search_history_service.mapper.SearchHistoryMapper;
import com.example.search_history_service.repository.SearchHistoryRepository;
import com.example.search_history_service.repository.httpclient.OtoClient;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.experimental.FieldDefaults;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;

@Slf4j
@Service
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class SearchHistoryService {
    SearchHistoryRepository repository;
    OtoClient otoClient;
    SearchHistoryMapper mapper;

    private Long getUserId(){
        var authentication = SecurityContextHolder.getContext().getAuthentication();
        Long userId = otoClient.getUserId(authentication.getName());
        return userId;
    }

    public SearchHistoryResponse createSearchHistory(SearchHistoryRequest searchHistoryRequest) {
        SearchHistory searchHistory = mapper.toEntity(searchHistoryRequest);

        searchHistory.setUserId(getUserId());

        //Gán thời gian tạo
        searchHistory.setDeleted(false);
        searchHistory.setCreatedAt(LocalDateTime.now());

        // Lưu vào database
        SearchHistory saved = repository.save(searchHistory);

        // Trả về DTO phản hồi (Response)
        return mapper.toDto(saved);
    }

    public List<SearchHistory> getRecentKeywords() {

        List<SearchHistory> histories =
                repository.findTop10ByUserIdAndDeletedFalseOrderByCreatedAtDesc(getUserId());

        log.debug("histories = {}", histories);


        return histories;
    }


    public void softDelete(Long id) {
        int updated = repository.softDeleteByIdAndUserId(id,getUserId());

        if (updated > 0) {
            log.info("🗑️ Đã soft delete SearchHistory id = {}, userId = {}", id,getUserId());
        } else {
            log.warn("⚠️ Không tìm thấy SearchHistory để xóa: id = {}, userId = {}", id, getUserId());
        }
    }


}
