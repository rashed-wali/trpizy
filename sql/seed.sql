USE tripzy_db;

INSERT INTO users (name, email, password_hash, phone, role) VALUES
  ('Admin User', 'admin@tripzy.local', 'demo_hash_admin', '01700000001', 'ADMIN'),
  ('Nadia Karim', 'tourist@tripzy.local', 'demo_hash_tourist', '01700000002', 'TOURIST'),
  ('Tariq Boat & Guide', 'vendor@tripzy.local', 'demo_hash_vendor', '01700000003', 'VENDOR');

INSERT INTO tourists (tourist_id, preferred_budget, home_district, contribution_points) VALUES
  (2, 15000.00, 'Dhaka', 25);

INSERT INTO vendors (vendor_id, business_name, business_type, nid_number, sub_status, avg_rating) VALUES
  (3, 'Sylhet River & Hills', 'BOAT', '1998123456', 'ACTIVE', 4.7);

INSERT INTO subscriptions (vendor_id, plan_type, amount, start_date, end_date, payment_status) VALUES
  (3, 'MONTHLY_BASIC', 500.00, '2026-12-01', '2026-12-31', 'PAID');

INSERT INTO spots (name, district, division, description, latitude, longitude, entry_fee) VALUES
  ('Coxs Bazar Sea Beach', 'Coxs Bazar', 'Chattogram', 'Long natural sea beach with local guides and transport.', 21.4272, 92.0058, 0.00),
  ('Ratargul Swamp Forest', 'Sylhet', 'Sylhet', 'Freshwater swamp forest best explored by wooden boat.', 25.0020, 91.9380, 50.00),
  ('Sajek Valley', 'Rangamati', 'Chattogram', 'Hilltop destination reached via chander gari / jeep.', 23.3819, 92.2938, 100.00);

INSERT INTO routes (start_spot_id, end_spot_id, transport_mode, standard_fare, distance_km, travel_time_mins) VALUES
  (2, 3, 'JEEP', 4500.00, 180.00, 300),
  (1, 3, 'BUS', 950.00, 260.00, 420);

INSERT INTO local_services (vendor_id, spot_id, service_name, service_type, base_fare, contact_no, status) VALUES
  (3, 2, 'Ratargul Morning Boat Ride', 'BOAT', 1200.00, '01700000003', 'AVAILABLE');

INSERT INTO public_washrooms (spot_id, added_by_user_id, location_name, facility_type, has_running_water, hygiene_rating, fee, cleanliness_status) VALUES
  (2, 2, 'Ratargul Jetty Washroom', 'FEMALE', TRUE, 4.2, 20.00, 'GOOD'),
  (1, 2, 'Sugandha Point Public Toilet', 'ACCESSIBLE', TRUE, 3.8, 10.00, 'FAIR');

INSERT INTO itineraries (tourist_id, title, duration_days, estimated_budget, is_community_shared) VALUES
  (2, '3-Day Sylhet & Hill Escape', 3, 12000.00, TRUE);

INSERT INTO itinerary_days (itinerary_id, spot_id, day_number, activity_details, estimated_cost) VALUES
  (1, 2, 1, 'Boat tour and local lunch', 2500.00);

INSERT INTO service_bookings (tourist_id, service_id, booking_date, total_amount, status) VALUES
  (2, 1, '2027-01-05', 1200.00, 'CONFIRMED');

INSERT INTO review_audits (tourist_id, entity_type, entity_id, rating, cleanliness_score, price_paid, is_overcharged_report, comment) VALUES
  (2, 'SERVICE', 1, 5, 4, 1200.00, FALSE, 'Fair fare and polite boatman.');

INSERT INTO safety_alerts (spot_id, reported_by_user_id, alert_type, title, description, severity, is_verified) VALUES
  (3, 2, 'ROAD_BLOCK', 'Hill road repair near Khagrachhari', 'Expect 30-45 min delay for jeeps.', 'MEDIUM', TRUE);