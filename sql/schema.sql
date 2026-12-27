CREATE DATABASE IF NOT EXISTS tripzy_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE tripzy_db;

CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  phone VARCHAR(30),
  role ENUM('TOURIST', 'VENDOR', 'ADMIN') NOT NULL DEFAULT 'TOURIST',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tourists (
  tourist_id INT PRIMARY KEY,
  preferred_budget DECIMAL(10,2) DEFAULT 0.00,
  home_district VARCHAR(80),
  contribution_points INT NOT NULL DEFAULT 0,
  CONSTRAINT fk_tourist_user FOREIGN KEY (tourist_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE vendors (
  vendor_id INT PRIMARY KEY,
  business_name VARCHAR(150) NOT NULL,
  business_type ENUM('GUIDE', 'BOAT', 'JEEP', 'CNG', 'HOTEL', 'RESTAURANT') NOT NULL,
  nid_number VARCHAR(40),
  sub_status ENUM('ACTIVE', 'INACTIVE', 'EXPIRED') NOT NULL DEFAULT 'INACTIVE',
  avg_rating FLOAT NOT NULL DEFAULT 0.0,
  CONSTRAINT fk_vendor_user FOREIGN KEY (vendor_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE subscriptions (
  subscription_id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  plan_type VARCHAR(50) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  payment_status ENUM('PAID', 'PENDING', 'FAILED') NOT NULL DEFAULT 'PENDING',
  CONSTRAINT fk_sub_vendor FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id) ON DELETE CASCADE
);

CREATE TABLE spots (
  spot_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(140) NOT NULL,
  district VARCHAR(80) NOT NULL,
  division VARCHAR(80) NOT NULL,
  description TEXT,
  latitude DOUBLE,
  longitude DOUBLE,
  entry_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE routes (
  route_id INT AUTO_INCREMENT PRIMARY KEY,
  start_spot_id INT NOT NULL,
  end_spot_id INT NOT NULL,
  transport_mode ENUM('CNG', 'JEEP', 'BOAT', 'BUS') NOT NULL,
  standard_fare DECIMAL(10,2) NOT NULL,
  distance_km DECIMAL(8,2),
  travel_time_mins INT,
  CONSTRAINT fk_route_start FOREIGN KEY (start_spot_id) REFERENCES spots(spot_id),
  CONSTRAINT fk_route_end FOREIGN KEY (end_spot_id) REFERENCES spots(spot_id)
);

CREATE TABLE local_services (
  service_id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  spot_id INT NOT NULL,
  service_name VARCHAR(150) NOT NULL,
  service_type ENUM('GUIDE', 'BOAT', 'JEEP', 'CNG', 'HOTEL', 'FOOD_SHOP') NOT NULL,
  base_fare DECIMAL(10,2) NOT NULL,
  contact_no VARCHAR(30),
  status ENUM('AVAILABLE', 'UNAVAILABLE', 'SUSPENDED') NOT NULL DEFAULT 'AVAILABLE',
  CONSTRAINT fk_service_vendor FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id) ON DELETE CASCADE,
  CONSTRAINT fk_service_spot FOREIGN KEY (spot_id) REFERENCES spots(spot_id)
);

CREATE TABLE itineraries (
  itinerary_id INT AUTO_INCREMENT PRIMARY KEY,
  tourist_id INT NOT NULL,
  title VARCHAR(160) NOT NULL,
  duration_days INT NOT NULL DEFAULT 1,
  estimated_budget DECIMAL(10,2) DEFAULT 0.00,
  is_community_shared BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_itin_tourist FOREIGN KEY (tourist_id) REFERENCES tourists(tourist_id) ON DELETE CASCADE
);

CREATE TABLE itinerary_days (
  day_id INT AUTO_INCREMENT PRIMARY KEY,
  itinerary_id INT NOT NULL,
  spot_id INT NOT NULL,
  day_number INT NOT NULL,
  activity_details TEXT,
  estimated_cost DECIMAL(10,2) DEFAULT 0.00,
  CONSTRAINT fk_day_itin FOREIGN KEY (itinerary_id) REFERENCES itineraries(itinerary_id) ON DELETE CASCADE,
  CONSTRAINT fk_day_spot FOREIGN KEY (spot_id) REFERENCES spots(spot_id)
);

CREATE TABLE public_washrooms (
  washroom_id INT AUTO_INCREMENT PRIMARY KEY,
  spot_id INT NOT NULL,
  added_by_user_id INT,
  location_name VARCHAR(150) NOT NULL,
  facility_type ENUM('MALE', 'FEMALE', 'ACCESSIBLE') NOT NULL,
  has_running_water BOOLEAN NOT NULL DEFAULT TRUE,
  hygiene_rating FLOAT NOT NULL DEFAULT 0.0,
  fee DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  cleanliness_status VARCHAR(50) DEFAULT 'GOOD',
  CONSTRAINT fk_wash_spot FOREIGN KEY (spot_id) REFERENCES spots(spot_id) ON DELETE CASCADE,
  CONSTRAINT fk_wash_user FOREIGN KEY (added_by_user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE TABLE service_bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  tourist_id INT NOT NULL,
  service_id INT NOT NULL,
  booking_date DATE NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  status ENUM('PENDING', 'CONFIRMED', 'COMPLETED', 'CANCELLED') NOT NULL DEFAULT 'PENDING',
  CONSTRAINT fk_booking_tourist FOREIGN KEY (tourist_id) REFERENCES tourists(tourist_id),
  CONSTRAINT fk_booking_service FOREIGN KEY (service_id) REFERENCES local_services(service_id)
);

CREATE TABLE review_audits (
  review_id INT AUTO_INCREMENT PRIMARY KEY,
  tourist_id INT NOT NULL,
  entity_type ENUM('SERVICE', 'WASHROOM', 'ITINERARY') NOT NULL,
  entity_id INT NOT NULL,
  rating INT NOT NULL,
  cleanliness_score INT,
  price_paid DECIMAL(10,2),
  is_overcharged_report BOOLEAN NOT NULL DEFAULT FALSE,
  comment TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_review_tourist FOREIGN KEY (tourist_id) REFERENCES tourists(tourist_id)
);

CREATE TABLE safety_alerts (
  alert_id INT AUTO_INCREMENT PRIMARY KEY,
  spot_id INT NOT NULL,
  reported_by_user_id INT,
  alert_type ENUM('SCAM_WARNING', 'WEATHER_ALERT', 'ROAD_BLOCK') NOT NULL,
  title VARCHAR(160) NOT NULL,
  description TEXT,
  severity ENUM('LOW', 'MEDIUM', 'HIGH') NOT NULL DEFAULT 'MEDIUM',
  is_verified BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_alert_spot FOREIGN KEY (spot_id) REFERENCES spots(spot_id) ON DELETE CASCADE,
  CONSTRAINT fk_alert_user FOREIGN KEY (reported_by_user_id) REFERENCES users(user_id) ON DELETE SET NULL
);