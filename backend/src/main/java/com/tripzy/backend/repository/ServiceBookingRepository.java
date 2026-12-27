package com.tripzy.backend.repository;

import com.tripzy.backend.model.ServiceBooking;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ServiceBookingRepository extends JpaRepository<ServiceBooking, Integer> {
    List<ServiceBooking> findByTouristId(Integer touristId);
}