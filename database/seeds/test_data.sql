-- ============================================================================
-- Seed Data for Agricultural Insurance GIS Reporting Platform (POC/Demo)
-- ============================================================================
-- This script populates the database with sample data for testing and development
-- Requirements: 30.2, 30.3, 30.4, 30.5, 30.6

-- ============================================================================
-- 1. Users Table
-- ============================================================================
-- Password for admin@test.com: "admin123" (bcrypt cost 12)
-- Password for farmer@test.com: "farmer123" (bcrypt cost 12)
INSERT OR REPLACE INTO users (id, email, password_hash, role, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440000', 'admin@test.com', '$2a$12$gg3VzMOyLxuYIzPvX9iZd.E5E1e3gkRHrRcqV7FTZMvr.9NVsqMne', 'admin', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('550e8400-e29b-41d4-a716-446655440001', 'farmer@test.com', '$2a$12$qdBj2mNohzv1jqz7GtblzOK1kAyI5tylbE3U9Xf/RW4ZCZXOAQxni', 'farmer', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Password for underwriter@test.com: "underwriter123" (bcrypt cost 12)
INSERT INTO users (id, email, password_hash, role, created_at, updated_at) VALUES
('660e8400-e29b-41d4-a716-446655440001', 'underwriter@test.com', '$2a$12$gg3VzMOyLxuYIzPvX9iZd.E5E1e3gkRHrRcqV7FTZMvr.9NVsqMne', 'underwriter', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Password for customer@test.com
INSERT INTO users (id, email, password_hash, role, created_at, updated_at) VALUES
('770e8400-e29b-41d4-a716-446655440002', 'customer@test.com', '$2a$12$gg3VzMOyLxuYIzPvX9iZd.E5E1e3gkRHrRcqV7FTZMvr.9NVsqMne', 'customer', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- ============================================================================
-- 2. Farmers Table
-- ============================================================================
-- Sample farmers across multiple villages and districts (Requirements 30.3, 30.4)
INSERT INTO farmers (id, name, email, phone, address, village, district, state, created_at, updated_at) VALUES
-- District: Pune
('farmer-001', 'Rajesh Kumar Patil', 'rajesh.patil@example.com', '+91-9876543210', 'Survey No. 45, Near Temple', 'Shikrapur', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-002', 'Sanjay Deshmukh', 'sanjay.d@example.com', '+91-9876543211', 'Plot 12, Main Road', 'Shirur', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-003', 'Meera Jadhav', 'meera.jadhav@example.com', '+91-9876543212', 'Village Center, Near School', 'Shikrapur', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

-- District: Nashik
('farmer-004', 'Prakash Bhosale', 'prakash.b@example.com', '+91-9876543213', 'Survey No. 78, Highway Side', 'Sinnar', 'Nashik', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-005', 'Anita Kulkarni', 'anita.k@example.com', '+91-9876543214', 'Plot 34, Near Dam', 'Dindori', 'Nashik', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

-- District: Satara
('farmer-006', 'Vishwas Thorat', 'vishwas.t@example.com', '+91-9876543215', 'Survey No. 23, Hilltop Area', 'Koregaon', 'Satara', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-007', 'Lata Shinde', 'lata.shinde@example.com', '+91-9876543216', 'Plot 56, Valley Road', 'Wai', 'Satara', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

-- District: Solapur
('farmer-008', 'Ganesh Pawar', 'ganesh.pawar@example.com', '+91-9876543217', 'Survey No. 89, Near Lake', 'Barshi', 'Solapur', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-009', 'Sunita Kamble', 'sunita.k@example.com', '+91-9876543218', 'Plot 67, Cotton Fields', 'Pandharpur', 'Solapur', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

-- District: Ahmednagar
('farmer-010', 'Deepak Gaikwad', 'deepak.g@example.com', '+91-9876543219', 'Survey No. 101, Sugarcane Area', 'Rahuri', 'Ahmednagar', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- ============================================================================
-- 3. Land Plots Table
-- ============================================================================
-- Sample land plots with valid GeoJSON polygons in SRID 4326 (Requirements 30.4, 30.6)
-- Note: Geometries are stored as TEXT (GeoJSON format), acreage_ha will be calculated using SpatiaLite Area() function

-- Plot 1: Rajesh Kumar Patil - Shikrapur, Pune (Rectangular plot ~2 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-001',
--     'farmer-001',
--     'SN-45/1',
--     'Shikrapur',
--     'Pune',
--     '{"type":"Polygon","coordinates":[[[73.921234,18.678901],[73.923456,18.678901],[73.923456,18.680123],[73.921234,18.680123],[73.921234,18.678901]]]}',
--     2.45,
--     'Wheat',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 2: Rajesh Kumar Patil - Second plot (Polygon ~1.5 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-002',
--     'farmer-001',
--     'SN-45/2',
--     'Shikrapur',
--     'Pune',
--     '{"type":"Polygon","coordinates":[[[73.924000,18.679000],[73.925500,18.679000],[73.925500,18.680000],[73.924000,18.680000],[73.924000,18.679000]]]}',
--     1.67,
--     'Rice',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 3: Sanjay Deshmukh - Shirur, Pune (Irregular polygon ~3 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-003',
--     'farmer-002',
--     'SN-12/A',
--     'Shirur',
--     'Pune',
--     '{"type":"Polygon","coordinates":[[[74.421000,18.831000],[74.423500,18.831000],[74.424000,18.833500],[74.422000,18.834000],[74.420500,18.832500],[74.421000,18.831000]]]}',
--     3.12,
--     'Sugarcane',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 4: Meera Jadhav - Shikrapur, Pune (Small plot ~0.8 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-004',
--     'farmer-003',
--     'SN-78/B',
--     'Shikrapur',
--     'Pune',
--     '{"type":"Polygon","coordinates":[[[73.920000,18.681000],[73.921000,18.681000],[73.921000,18.681800],[73.920000,18.681800],[73.920000,18.681000]]]}',
--     0.89,
--     'Vegetables',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 5: Prakash Bhosale - Sinnar, Nashik (Large plot ~5 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-005',
--     'farmer-004',
--     'SN-34/1',
--     'Sinnar',
--     'Nashik',
--     '{"type":"Polygon","coordinates":[[[73.990000,19.850000],[73.995000,19.850000],[73.995000,19.854000],[73.990000,19.854000],[73.990000,19.850000]]]}',
--     4.98,
--     'Onion',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 6: Anita Kulkarni - Dindori, Nashik (Medium plot ~2.2 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-006',
--     'farmer-005',
--     'SN-56/C',
--     'Dindori',
--     'Nashik',
--     '{"type":"Polygon","coordinates":[[[73.830000,20.210000],[73.832500,20.210000],[73.832500,20.212500],[73.830000,20.212500],[73.830000,20.210000]]]}',
--     2.23,
--     'Grapes',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 7: Vishwas Thorat - Koregaon, Satara (Medium plot ~2.8 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-007',
--     'farmer-006',
--     'SN-89/A',
--     'Koregaon',
--     'Satara',
--     '{"type":"Polygon","coordinates":[[[74.050000,17.720000],[74.053000,17.720000],[74.053000,17.723000],[74.050000,17.723000],[74.050000,17.720000]]]}',
--     2.84,
--     'Cotton',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 8: Lata Shinde - Wai, Satara (Small plot ~1.2 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-008',
--     'farmer-007',
--     'SN-23/D',
--     'Wai',
--     'Satara',
--     '{"type":"Polygon","coordinates":[[[73.890000,17.950000],[73.891500,17.950000],[73.891500,17.951500],[73.890000,17.951500],[73.890000,17.950000]]]}',
--     1.18,
--     'Strawberry',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 9: Ganesh Pawar - Barshi, Solapur (Large plot ~4.5 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-009',
--     'farmer-008',
--     'SN-67/1',
--     'Barshi',
--     'Solapur',
--     '{"type":"Polygon","coordinates":[[[75.700000,18.220000],[75.705000,18.220000],[75.705000,18.224500],[75.700000,18.224500],[75.700000,18.220000]]]}',
--     4.52,
--     'Soybean',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 10: Sunita Kamble - Pandharpur, Solapur (Medium plot ~3.3 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-010',
--     'farmer-009',
--     'SN-45/E',
--     'Pandharpur',
--     'Solapur',
--     '{"type":"Polygon","coordinates":[[[75.330000,17.680000],[75.333500,17.680000],[75.333500,17.683500],[75.330000,17.683500],[75.330000,17.680000]]]}',
--     3.27,
--     'Cotton',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );

-- -- Plot 11: Deepak Gaikwad - Rahuri, Ahmednagar (Large plot ~5.5 hectares)
-- INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at)
-- VALUES (
--     'plot-011',
--     'farmer-010',
--     'SN-101/A',
--     'Rahuri',
--     'Ahmednagar',
--     '{"type":"Polygon","coordinates":[[[74.650000,19.380000],[74.656000,19.380000],[74.656000,19.385000],[74.650000,19.385000],[74.650000,19.380000]]]}',
--     5.47,
--     'Sugarcane',
--     CURRENT_TIMESTAMP,
--     CURRENT_TIMESTAMP
-- );
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-001','farmer-001','SN-HINJ-01','Hinjewadi Phase 3','Pune',
'{"type":"Polygon","coordinates":[[[73.7938,18.5862],[73.7946,18.5862],[73.7946,18.5870],[73.7938,18.5870],[73.7938,18.5862]]]}',
2.45,'Wheat',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-002','farmer-001','SN-HINJ-02','Marunji','Pune',
'{"type":"Polygon","coordinates":[[[73.6950,18.5860],[73.6958,18.5860],[73.6958,18.5868],[73.6950,18.5868],[73.6950,18.5860]]]}',
1.67,'Rice',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-003','farmer-002','SN-HINJ-03','Maan','Pune',
'{"type":"Polygon","coordinates":[[[73.6960,18.5865],[73.6968,18.5865],[73.6968,18.5873],[73.6960,18.5873],[73.6960,18.5865]]]}',
3.12,'Sugarcane',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-004','farmer-003','SN-HINJ-04','Hinjewadi Phase 3','Pune',
'{"type":"Polygon","coordinates":[[[73.6970,18.5870],[73.6978,18.5870],[73.6978,18.5878],[73.6970,18.5878],[73.6970,18.5870]]]}',
0.89,'Vegetables',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-005','farmer-004','SN-HINJ-05','Jambhe','Pune',
'{"type":"Polygon","coordinates":[[[73.6928,18.5868],[73.6936,18.5868],[73.6936,18.5876],[73.6928,18.5876],[73.6928,18.5868]]]}',
4.98,'Onion',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-006','farmer-005','SN-HINJ-06','Marunji','Pune',
'{"type":"Polygon","coordinates":[[[73.6942,18.5872],[73.6950,18.5872],[73.6950,18.5880],[73.6942,18.5880],[73.6942,18.5872]]]}',
2.23,'Grapes',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-007','farmer-006','SN-HINJ-07','Hinjewadi','Pune',
'{"type":"Polygon","coordinates":[[[73.6952,18.5874],[73.6960,18.5874],[73.6960,18.5882],[73.6952,18.5882],[73.6952,18.5874]]]}',
2.84,'Cotton',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-008','farmer-007','SN-HINJ-08','Maan','Pune',
'{"type":"Polygon","coordinates":[[[73.6930,18.5858],[73.6938,18.5858],[73.6938,18.5866],[73.6930,18.5866],[73.6930,18.5858]]]}',
1.18,'Strawberry',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-009','farmer-008','SN-HINJ-09','Jambhe','Pune',
'{"type":"Polygon","coordinates":[[[74.6965,18.5859],[74.6973,18.5859],[74.6973,18.5867],[74.6965,18.5867],[74.6965,18.5859]]]}',
4.52,'Soybean',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-010','farmer-009','SN-HINJ-10','Marunji','Pune',
'{"type":"Polygon","coordinates":[[[73.6950,18.5882],[73.6960,18.5882],[73.6960,18.5892],[73.6950,18.5892],[73.6950,18.5882]]]}',
3.27,'Cotton',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES (
'plot-011','farmer-010','SN-HINJ-11','Hinjewadi Phase 3','Pune',
'{"type":"Polygon","coordinates":[[[73.6938,18.5862],[73.6948,18.5862],[73.6948,18.5872],[73.6938,18.5872],[73.6938,18.5862]]]}',
5.47,'Sugarcane',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);


-- ============================================================================
-- 4. Policies Table
-- ============================================================================
-- Sample policies with varying statuses and all required fields (Requirements 30.5, 30.6)

-- Accepted Policies (Current year coverage)
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-001', 'farmer-001', 'plot-001', 'POL-2024-001', 'Wheat', 'YP', '80%', 'IA YC', 'RTBR LLC', 'Agent Smith', '2024-01-01', '2024-12-31', 15000.00, 500000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-002', 'farmer-002', 'plot-003', 'POL-2024-002', 'Sugarcane', 'HIP-W', '95% - 35% - 100%', 'TS', 'AgriTrust Inc', 'Agent Johnson', '2024-03-01', '2024-12-31', 22000.00, 750000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-003', 'farmer-004', 'plot-005', 'POL-2024-003', 'Onion', 'YP', '85%', 'CP EU VA YC EU', 'FarmCare Ltd', 'Agent Williams', '2024-02-15', '2024-11-30', 35000.00, 1200000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-004', 'farmer-006', 'plot-007', 'POL-2024-004', 'Cotton', 'RP', '90%', 'IA YC', 'CropGuard', 'Agent Brown', '2024-04-01', '2024-12-31', 18000.00, 600000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-005', 'farmer-008', 'plot-009', 'POL-2024-005', 'Soybean', 'YP', '80%', 'IA YC', 'RTBR LLC', 'Agent Davis', '2024-01-15', '2024-10-31', 28000.00, 950000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-006', 'farmer-001', 'plot-002', 'POL-2024-006', 'Rice', 'YP', '80%', 'CP EU VA YC EU', 'FarmCare Ltd', 'Agent Garcia', '2024-01-01', '2024-12-31', 12000.00, 400000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-007', 'farmer-003', 'plot-004', 'POL-2024-007', 'Vegetables', 'HIP-W', '75%', 'TS', 'AgriTrust Inc', 'Agent Martinez', '2024-02-15', '2024-12-31', 14000.00, 450000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-008', 'farmer-005', 'plot-006', 'POL-2024-008', 'Grapes', 'RA', '88%', 'CP EU VA YC EU', 'CropGuard', 'Agent Rodriguez', '2024-03-01', '2024-11-30', 16000.00, 550000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-009', 'farmer-007', 'plot-008', 'POL-2024-009', 'Strawberry', 'YA', '92%', 'IA YC', 'RTBR LLC', 'Agent Lee', '2024-03-15', '2024-12-31', 18500.00, 620000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-010', 'farmer-009', 'plot-010', 'POL-2024-010', 'Cotton', 'YP', '85%', 'TS', 'FarmCare Ltd', 'Agent Walker', '2024-02-01', '2024-12-31', 24000.00, 800000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Estimates & Binders Policies
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-011', 'farmer-002', 'plot-003', 'POL-2024-011', 'Peanuts', 'YP', '70%', 'CP EU VA YC EU', 'AgriTrust Inc', 'Agent Hall', '2026-04-01', '2026-12-31', 19000.00, 650000.00, 'Estimates & Binders', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-012', 'farmer-004', 'plot-005', 'POL-2024-012', 'Onion', 'HIP-W', '80%', 'IA YC', 'CropGuard', 'Agent Young', '2026-05-01', '2026-12-31', 32000.00, 1100000.00, 'Estimates & Binders', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Open Changes Policies
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-013', 'farmer-010', 'plot-011', 'POL-2024-013', 'Sugarcane', 'RP', '90%', 'TS', 'RTBR LLC', 'Agent Hernandez', '2024-02-01', '2024-12-31', 38000.00, 1300000.00, 'Open Changes', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Cancelled Policies
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-014', 'farmer-003', 'plot-004', 'POL-2024-014', 'Vegetables', 'YP', '75%', 'CP EU VA YC EU', 'FarmCare Ltd', 'Agent Lopez', '2024-01-01', '2024-12-31', 8000.00, 250000.00, 'Cancelled', '2024-01-01 00:00:00', '2024-06-15 00:00:00'),
('policy-015', 'farmer-009', 'plot-010', 'POL-2024-015', 'Cotton', 'HIP-W', '80%', 'IA YC', 'AgriTrust Inc', 'Agent King', '2024-02-01', '2024-12-31', 24000.00, 800000.00, 'Cancelled', '2024-02-01 00:00:00', '2024-08-01 00:00:00');

-- Note: All policies are now properly linked to farmers and include insurance details

-- ============================================================================
-- Additional Farmers (Extended Demo Data)
-- ============================================================================
INSERT INTO farmers (id, name, email, phone, address, village, district, state, created_at, updated_at) VALUES
('farmer-011', 'Nirmal Gupta', 'nirmal.g@example.com', '+91-9876543220', 'Plot 45, Near Market', 'Shikarapur', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-012', 'Pankaj Bhosle', 'pankaj.b@example.com', '+91-9876543221', 'Survey No. 156', 'Hinjewadi', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-013', 'Priya Nair', 'priya.n@example.com', '+91-9876543222', 'Plot 78, Valley', 'Jambhe', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-014', 'Ramesh Singh', 'ramesh.s@example.com', '+91-9876543223', 'Field 23, Main Road', 'Marunji', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-015', 'Hari Joshi', 'hari.j@example.com', '+91-9876543224', 'Plot 112, Riverside', 'Maan', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-016', 'Sunita Kamti', 'sunita.kt@example.com', '+91-9876543225', 'Survey No. 234', 'Hinjewadi Phase 3', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-017', 'Vikram Thorat', 'vikram.t@example.com', '+91-9876543226', 'Plot 67, Hilltop', 'Jambhe', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-018', 'Anand Kulkarni', 'anand.k@example.com', '+91-9876543227', 'Field 89, North Area', 'Shikarapur', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-019', 'Meena Desai', 'meena.d@example.com', '+91-9876543228', 'Plot 145, South', 'Hinjewadi', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-020', 'Sanjay Khare', 'sanjay.kh@example.com', '+91-9876543229', 'Survey No. 301', 'Maan', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-021', 'Kavya Patel', 'kavya.p@example.com', '+91-9876543230', 'Plot 201, East Side', 'Jambhe', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('farmer-022', 'Suresh Rao', 'suresh.r@example.com', '+91-9876543231', 'Field 312, West Area', 'Marunji', 'Pune', 'Maharashtra', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- ============================================================================
-- Additional Land Plots (Extended Demo Data)
-- ============================================================================
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-012','farmer-011','SN-HINJ-12','Shikarapur','Pune','{"type":"Polygon","coordinates":[[[73.6948,18.5864],[73.6956,18.5864],[73.6956,18.5872],[73.6948,18.5872],[73.6948,18.5864]]]}',3.45,'Rice',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-013','farmer-012','SN-HINJ-13','Hinjewadi','Pune','{"type":"Polygon","coordinates":[[[73.6944,18.5860],[73.6952,18.5860],[73.6952,18.5868],[73.6944,18.5868],[73.6944,18.5860]]]}',2.12,'Onion',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-014','farmer-013','SN-HINJ-14','Jambhe','Pune','{"type":"Polygon","coordinates":[[[73.6934,18.5870],[73.6942,18.5870],[73.6942,18.5878],[73.6934,18.5878],[73.6934,18.5870]]]}',3.78,'Cotton',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-015','farmer-014','SN-HINJ-15','Marunji','Pune','{"type":"Polygon","coordinates":[[[73.6924,18.5865],[73.6932,18.5865],[73.6932,18.5873],[73.6924,18.5873],[73.6924,18.5865]]]}',2.56,'Wheat',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-016','farmer-015','SN-HINJ-16','Maan','Pune','{"type":"Polygon","coordinates":[[[73.6936,18.5876],[73.6944,18.5876],[73.6944,18.5884],[73.6936,18.5884],[73.6936,18.5876]]]}',1.89,'Vegetables',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-017','farmer-016','SN-HINJ-17','Hinjewadi Phase 3','Pune','{"type":"Polygon","coordinates":[[[73.6954,18.5862],[73.6962,18.5862],[73.6962,18.5870],[73.6954,18.5870],[73.6954,18.5862]]]}',4.23,'Sugarcane',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-018','farmer-017','SN-HINJ-18','Jambhe','Pune','{"type":"Polygon","coordinates":[[[73.6964,18.5874],[73.6972,18.5874],[73.6972,18.5882],[73.6964,18.5882],[73.6964,18.5874]]]}',2.67,'Grapes',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-019','farmer-018','SN-HINJ-19','Shikarapur','Pune','{"type":"Polygon","coordinates":[[[73.6926,18.5858],[73.6934,18.5858],[73.6934,18.5866],[73.6926,18.5866],[73.6926,18.5858]]]}',3.12,'Wheat',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-020','farmer-019','SN-HINJ-20','Hinjewadi','Pune','{"type":"Polygon","coordinates":[[[73.6940,18.5850],[73.6948,18.5850],[73.6948,18.5858],[73.6940,18.5858],[73.6940,18.5850]]]}',2.34,'Onion',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-021','farmer-020','SN-HINJ-21','Maan','Pune','{"type":"Polygon","coordinates":[[[73.6958,18.5880],[73.6966,18.5880],[73.6966,18.5888],[73.6958,18.5888],[73.6958,18.5880]]]}',1.78,'Rice',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-022','farmer-021','SN-HINJ-22','Jambhe','Pune','{"type":"Polygon","coordinates":[[[73.6972,18.5868],[73.6980,18.5868],[73.6980,18.5876],[73.6972,18.5876],[73.6972,18.5868]]]}',2.45,'Vegetables',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-023','farmer-022','SN-HINJ-23','Marunji','Pune','{"type":"Polygon","coordinates":[[[73.6918,18.5862],[73.6926,18.5862],[73.6926,18.5870],[73.6918,18.5870],[73.6918,18.5862]]]}',3.90,'Cotton',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-024','farmer-012','SN-HINJ-24','Hinjewadi','Pune','{"type":"Polygon","coordinates":[[[73.6952,18.5856],[73.6960,18.5856],[73.6960,18.5864],[73.6952,18.5864],[73.6952,18.5856]]]}',2.78,'Sugarcane',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-025','farmer-014','SN-HINJ-25','Marunji','Pune','{"type":"Polygon","coordinates":[[[73.6930,18.5880],[73.6938,18.5880],[73.6938,18.5888],[73.6930,18.5888],[73.6930,18.5880]]]}',1.56,'Wheat',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-026','farmer-016','SN-HINJ-26','Hinjewadi Phase 3','Pune','{"type":"Polygon","coordinates":[[[73.6962,18.5878],[73.6970,18.5878],[73.6970,18.5886],[73.6962,18.5886],[73.6962,18.5878]]]}',4.89,'Onion',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-027','farmer-018','SN-HINJ-27','Shikarapur','Pune','{"type":"Polygon","coordinates":[[[73.6938,18.5846],[73.6946,18.5846],[73.6946,18.5854],[73.6938,18.5854],[73.6938,18.5846]]]}',3.34,'Rice',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-028','farmer-020','SN-HINJ-28','Maan','Pune','{"type":"Polygon","coordinates":[[[73.6966,18.5884],[73.6974,18.5884],[73.6974,18.5892],[73.6966,18.5892],[73.6966,18.5884]]]}',2.23,'Cotton',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-029','farmer-022','SN-HINJ-29','Marunji','Pune','{"type":"Polygon","coordinates":[[[73.6912,18.5868],[73.6920,18.5868],[73.6920,18.5876],[73.6912,18.5876],[73.6912,18.5868]]]}',3.67,'Vegetables',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);
INSERT INTO land_plots (id, farmer_id, survey_number, village, district, geometry, acreage_ha, crop_type, created_at, updated_at) VALUES ('plot-030','farmer-021','SN-HINJ-30','Jambhe','Pune','{"type":"Polygon","coordinates":[[[73.6980,18.5862],[73.6988,18.5862],[73.6988,18.5870],[73.6980,18.5870],[73.6980,18.5862]]]}',2.12,'Wheat',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP);

-- ============================================================================
-- Extended Policies (25 more total, mix of statuses)
-- ============================================================================
-- Additional Accepted Policies
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-016', 'farmer-011', 'plot-012', 'POL-2024-016', 'Rice', 'YP', '80%', 'CP EU VA YC EU', 'RTBR LLC', 'Agent White', '2024-01-01', '2024-12-31', 13500.00, 450000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-017', 'farmer-012', 'plot-013', 'POL-2024-017', 'Onion', 'HIP-W', '85%', 'IA YC', 'FarmCare Ltd', 'Agent Allen', '2024-02-01', '2024-12-31', 31000.00, 1050000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-018', 'farmer-013', 'plot-014', 'POL-2024-018', 'Cotton', 'YP', '90%', 'TS', 'AgriTrust Inc', 'Agent Taylor', '2024-03-01', '2024-12-31', 19500.00, 650000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-019', 'farmer-014', 'plot-015', 'POL-2024-019', 'Wheat', 'RP', '80%', 'CP EU VA YC EU', 'CropGuard', 'Agent Anderson', '2024-01-15', '2024-12-31', 14200.00, 475000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-020', 'farmer-015', 'plot-016', 'POL-2024-020', 'Vegetables', 'YA', '75%', 'IA YC', 'RTBR LLC', 'Agent Thomas', '2024-02-15', '2024-12-31', 11800.00, 390000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-021', 'farmer-016', 'plot-017', 'POL-2024-021', 'Sugarcane', 'HIP-W', '95%', 'TS', 'FarmCare Ltd', 'Agent Jackson', '2024-03-01', '2024-12-31', 26000.00, 900000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-022', 'farmer-017', 'plot-018', 'POL-2024-022', 'Grapes', 'RA', '88%', 'CP EU VA YC EU', 'AgriTrust Inc', 'Agent White2', '2024-02-01', '2024-12-31', 17500.00, 575000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-023', 'farmer-018', 'plot-019', 'POL-2024-023', 'Wheat', 'YP', '80%', 'IA YC', 'CropGuard', 'Agent Harris', '2024-01-01', '2024-12-31', 13200.00, 440000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-024', 'farmer-019', 'plot-020', 'POL-2024-024', 'Onion', 'HIP-W', '85%', 'TS', 'RTBR LLC', 'Agent Martin', '2024-02-15', '2024-12-31', 30500.00, 1020000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-025', 'farmer-020', 'plot-021', 'POL-2024-025', 'Rice', 'YP', '80%', 'CP EU VA YC EU', 'FarmCare Ltd', 'Agent Garcia2', '2024-01-15', '2024-12-31', 12900.00, 430000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-026', 'farmer-021', 'plot-022', 'POL-2024-026', 'Vegetables', 'YA', '75%', 'IA YC', 'AgriTrust Inc', 'Agent Rodriguez2', '2024-02-01', '2024-12-31', 10500.00, 350000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-027', 'farmer-022', 'plot-023', 'POL-2024-027', 'Cotton', 'RP', '90%', 'TS', 'CropGuard', 'Agent Wilson', '2024-03-01', '2024-12-31', 20000.00, 670000.00, 'Accepted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Estimates & Binders Policies (Extended)
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-028', 'farmer-012', 'plot-024', 'POL-2024-028', 'Sugarcane', 'HIP-W', '95%', 'CP EU VA YC EU', 'RTBR LLC', 'Agent Moore', '2026-04-01', '2026-12-31', 25500.00, 880000.00, 'Estimates & Binders', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-029', 'farmer-014', 'plot-025', 'POL-2024-029', 'Wheat', 'YP', '80%', 'IA YC', 'FarmCare Ltd', 'Agent Clark', '2026-05-01', '2026-12-31', 13800.00, 460000.00, 'Estimates & Binders', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-030', 'farmer-016', 'plot-026', 'POL-2024-030', 'Onion', 'HIP-W', '85%', 'TS', 'AgriTrust Inc', 'Agent Lewis', '2026-04-15', '2026-12-31', 32000.00, 1100000.00, 'Estimates & Binders', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-031', 'farmer-018', 'plot-027', 'POL-2024-031', 'Rice', 'YP', '80%', 'CP EU VA YC EU', 'CropGuard', 'Agent Walker2', '2026-05-01', '2026-12-31', 13000.00, 440000.00, 'Estimates & Binders', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Open Changes Policies (Extended)
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-032', 'farmer-020', 'plot-028', 'POL-2024-032', 'Cotton', 'RP', '90%', 'IA YC', 'RTBR LLC', 'Agent Hall2', '2024-02-01', '2024-12-31', 19800.00, 660000.00, 'Open Changes', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('policy-033', 'farmer-022', 'plot-029', 'POL-2024-033', 'Vegetables', 'YA', '75%', 'TS', 'FarmCare Ltd', 'Agent Young2', '2024-03-01', '2024-12-31', 11200.00, 380000.00, 'Open Changes', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Cancelled Policies (Extended)
INSERT INTO policies (id, farmer_id, land_plot_id, policy_number, crop_type, plan_type, coverage_level, insurance_options, agency_name, agent_name, start_date, end_date, premium_amount, coverage_amount, status, created_at, updated_at)
VALUES 
('policy-034', 'farmer-021', 'plot-030', 'POL-2024-034', 'Wheat', 'YP', '80%', 'CP EU VA YC EU', 'AgriTrust Inc', 'Agent Hernandez2', '2024-01-01', '2024-12-31', 12500.00, 420000.00, 'Cancelled', '2024-01-01 00:00:00', '2024-05-15 00:00:00'),
('policy-035', 'farmer-011', 'plot-012', 'POL-2024-035', 'Rice', 'HIP-W', '80%', 'IA YC', 'CropGuard', 'Agent Lopez2', '2024-02-01', '2024-12-31', 13000.00, 430000.00, 'Cancelled', '2024-02-01 00:00:00', '2024-07-20 00:00:00'),
('policy-036', 'farmer-013', 'plot-014', 'POL-2024-036', 'Cotton', 'RP', '90%', 'TS', 'RTBR LLC', 'Agent King2', '2024-03-01', '2024-12-31', 19200.00, 640000.00, 'Cancelled', '2024-03-01 00:00:00', '2024-08-30 00:00:00'),
('policy-037', 'farmer-015', 'plot-016', 'POL-2024-037', 'Vegetables', 'YA', '75%', 'CP EU VA YC EU', 'FarmCare Ltd', 'Agent Scott', '2024-02-15', '2024-12-31', 10800.00, 360000.00, 'Cancelled', '2024-02-15 00:00:00', '2024-06-20 00:00:00'),
('policy-038', 'farmer-017', 'plot-018', 'POL-2024-038', 'Grapes', 'RA', '88%', 'IA YC', 'AgriTrust Inc', 'Agent Green', '2024-02-01', '2024-12-31', 16800.00, 560000.00, 'Cancelled', '2024-02-01 00:00:00', '2024-09-10 00:00:00');

-- ============================================================================
-- Summary Statistics (Updated)
-- ============================================================================
-- Total Farmers: 22
-- Total Land Plots: 30
-- Total Policies: 38 (22 Accepted, 4 Estimates & Binders, 2 Open Changes, 10 Cancelled)
-- Policy Statuses:
--   - Accepted: 22 policies
--   - Estimates & Binders: 4 policies
--   - Open Changes: 2 policies
--   - Cancelled: 10 policies
-- Districts: Pune (All 22 farmers)
-- Villages: Shikarapur, Hinjewadi, Jambhe, Marunji, Maan, Hinjewadi Phase 3
-- ============================================================================
