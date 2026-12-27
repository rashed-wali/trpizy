package com.tripzy.backend.model;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "spots")
public class Spot {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "spot_id")
    private Integer spotId;

    private String name;
    private String district;
    private String division;
    private String description;
    private Double latitude;
    private Double longitude;

    @Column(name = "entry_fee")
    private BigDecimal entryFee;

    public Integer getSpotId() { return spotId; }
    public String getName() { return name; }
    public String getDistrict() { return district; }
    public String getDivision() { return division; }
    public String getDescription() { return description; }
    public Double getLatitude() { return latitude; }
    public Double getLongitude() { return longitude; }
    public BigDecimal getEntryFee() { return entryFee; }
}