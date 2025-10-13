package com.example.search_history_service.dto.response;

import lombok.AccessLevel;
import lombok.Data;
import lombok.experimental.FieldDefaults;

public interface KeywordStat {
    String getKeyword();
    Long getTotal();
}
