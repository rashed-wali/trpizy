package com.tripzy.backend.repository;

import com.tripzy.backend.model.LocalService;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface LocalServiceRepository extends JpaRepository<LocalService, Integer> {
    List<LocalService> findBySpotId(Integer spotId);
}