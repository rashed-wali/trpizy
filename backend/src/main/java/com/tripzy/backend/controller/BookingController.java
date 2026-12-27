package com.tripzy.backend.controller;

import com.tripzy.backend.model.LocalService;
import com.tripzy.backend.model.ServiceBooking;
import com.tripzy.backend.repository.LocalServiceRepository;
import com.tripzy.backend.repository.ServiceBookingRepository;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class BookingController {
    private final LocalServiceRepository serviceRepo;
    private final ServiceBookingRepository bookingRepo;

    public BookingController(LocalServiceRepository serviceRepo, ServiceBookingRepository bookingRepo) {
        this.serviceRepo = serviceRepo;
        this.bookingRepo = bookingRepo;
    }

    @GetMapping("/services")
    public List<LocalService> getServices(@RequestParam(required = false) Integer spotId) {
        return spotId == null ? serviceRepo.findAll() : serviceRepo.findBySpotId(spotId);
    }

    @GetMapping("/bookings")
    public List<ServiceBooking> getBookings(@RequestParam Integer touristId) {
        return bookingRepo.findByTouristId(touristId);
    }

    @PostMapping("/bookings")
    public ResponseEntity<?> createBooking(@RequestBody Map<String, Object> body) {
        Integer touristId = ((Number) body.get("touristId")).intValue();
        Integer serviceId = ((Number) body.get("serviceId")).intValue();

        LocalService svc = serviceRepo.findById(serviceId).orElse(null);
        if (svc == null) {
            return ResponseEntity.badRequest().body(Map.of("error", "Service not found"));
        }

        ServiceBooking booking = new ServiceBooking();
        booking.setTouristId(touristId);
        booking.setServiceId(serviceId);
        booking.setBookingDate(Date.valueOf(LocalDate.now().plusDays(1)));
        booking.setTotalAmount(svc.getBaseFare());
        booking.setStatus("PENDING");

        return ResponseEntity.ok(bookingRepo.save(booking));
    }
}