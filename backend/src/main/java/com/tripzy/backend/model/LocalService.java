package com.tripzy.backend.model;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "local_services")
public class LocalService {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "service_id")
    private Integer serviceId;

    @Column(name = "vendor_id")
    private Integer vendorId;

    @Column(name = "spot_id")
    private Integer spotId;

    @Column(name = "service_name")
    private String serviceName;

    @Column(name = "service_type")
    private String serviceType;

    @Column(name = "base_fare")
    private BigDecimal baseFare;

    @Column(name = "contact_no")
    private String contactNo;

    private String status;

    public Integer getServiceId() { return serviceId; }
    public Integer getVendorId() { return vendorId; }
    public Integer getSpotId() { return spotId; }
    public String getServiceName() { return serviceName; }
    public String getServiceType() { return serviceType; }
    public BigDecimal getBaseFare() { return baseFare; }
    public String getContactNo() { return contactNo; }
    public String getStatus() { return status; }
}