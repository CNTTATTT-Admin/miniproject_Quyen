package com.example.search_history_service.repository;

import com.example.search_history_service.dto.response.SearchHistoryResponse;
import com.example.search_history_service.entity.SearchHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public interface SearchHistoryRepository extends JpaRepository<SearchHistory, Long> {


    @Query("""
    SELECT s
    FROM SearchHistory s
    WHERE s.userId = :userId
      AND s.deleted = false
    ORDER BY s.createdAt DESC
    """)
    List<SearchHistory> findTop10ByUserIdAndDeletedFalseOrderByCreatedAtDesc(Long userId);


    @Modifying
    @Transactional
    @Query("UPDATE SearchHistory s SET s.deleted = true WHERE s.id = :id AND s.userId = :userId")
    int softDeleteByIdAndUserId(@Param("id") Long id, @Param("userId") Long userId);


}
