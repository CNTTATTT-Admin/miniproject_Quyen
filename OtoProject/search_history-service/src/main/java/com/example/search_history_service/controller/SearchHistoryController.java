package com.example.search_history_service.controller;

import com.example.search_history_service.dto.request.SearchHistoryRequest;
import com.example.search_history_service.dto.response.ApiResponse;
import com.example.search_history_service.dto.response.SearchHistoryResponse;
import com.example.search_history_service.entity.SearchHistory;
import com.example.search_history_service.service.SearchHistoryService;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
@RequestMapping("/searchHistory")
public class SearchHistoryController {
    SearchHistoryService searchHistoryService;
    @PostMapping("/create")
    public ApiResponse<SearchHistoryResponse> createSearchHistory(
            @RequestBody SearchHistoryRequest request) {

        SearchHistoryResponse response = searchHistoryService.createSearchHistory(request);
        return ApiResponse.<SearchHistoryResponse>builder()
                .message("Created search history successfully")
                .result(response)
                .build();
    }
    @GetMapping("/getHistory")
    public ApiResponse<List<SearchHistory>> getRecentKeywords() {
        return ApiResponse.<List<SearchHistory>>builder()
                .result(searchHistoryService.getRecentKeywords())
                .build();
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Void> softDelete(
            @PathVariable Long id

    ) {
        searchHistoryService.softDelete(id);
        return ApiResponse.<Void>builder()
                .message("Xóa mềm thành công")
                .build();
    }


}
