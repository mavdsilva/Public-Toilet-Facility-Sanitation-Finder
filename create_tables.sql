-- ========================================================
-- DATABASE SETUP: Public Toilet Facilitation & Sanitization Finder (Mumbai & Navi Mumbai)
-- ========================================================

-- Create database
CREATE DATABASE toilet_finder_db;

-- Connect to the database
\c toilet_finder_db;

-- Create schema
CREATE SCHEMA IF NOT EXISTS toilet_finder_schema AUTHORIZATION postgres;

-- Switch to that schema
SET search_path TO toilet_finder_schema;

-- ========================================================
-- TABLE 1: USERS
-- ========================================================
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================================================
-- TABLE 2: TOILETS
-- ========================================================
CREATE TABLE IF NOT EXISTS toilets (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    address TEXT NOT NULL,
    area VARCHAR(100),
    city VARCHAR(50) DEFAULT 'Mumbai',
    latitude DOUBLE PRECISION NOT NULL,
    longitude DOUBLE PRECISION NOT NULL,
    cleanliness_rating DECIMAL(2,1) DEFAULT 0.0,
    accessibility VARCHAR(50) DEFAULT 'General',
    is_verified BOOLEAN DEFAULT FALSE,
    added_by INTEGER REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================================================
-- TABLE 3: REVIEWS
-- ========================================================
CREATE TABLE IF NOT EXISTS reviews (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    toilet_id INTEGER REFERENCES toilets(id) ON DELETE CASCADE,
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================================================
-- TABLE 4: MAINTENANCE / SANITIZATION RECORDS
-- ========================================================
CREATE TABLE IF NOT EXISTS maintenance_records (
    id SERIAL PRIMARY KEY,
    toilet_id INTEGER REFERENCES toilets(id) ON DELETE CASCADE,
    cleaned_by VARCHAR(100),
    last_cleaned_date DATE NOT NULL,
    remarks TEXT,
    next_schedule DATE
);

-- ========================================================
-- SAMPLE DATA (Mumbai & Navi Mumbai)
-- ========================================================
INSERT INTO users (full_name, email, password, role)
VALUES 
('BMC Admin', 'admin@mumbai.gov.in', 'admin123', 'ADMIN')
ON CONFLICT (email) DO NOTHING;

INSERT INTO toilets (name, address, area, city, latitude, longitude, cleanliness_rating, accessibility, is_verified, added_by)
VALUES 
('Gateway Toilet Complex', 'Near Gateway of India, Colaba', 'Colaba', 'Mumbai', 18.9218, 72.8347, 4.3, 'Wheelchair Accessible', TRUE, 1),
('Marine Drive Public Toilet', 'Opp. Chowpatty Beach', 'Marine Lines', 'Mumbai', 18.9524, 72.8122, 4.0, 'General', TRUE, 1),
('Kurla Station Toilet Block', 'East side, near Bus Depot', 'Kurla', 'Mumbai', 19.0651, 72.8804, 3.7, 'General', TRUE, 1),
('Vashi Railway Toilet Complex', 'Near Vashi Station, Sector 30', 'Vashi', 'Navi Mumbai', 19.0650, 73.0010, 4.1, 'Wheelchair Accessible', TRUE, 1),
('Belapur CBD Toilet', 'Near CBD Bus Stop, Sector 11', 'CBD Belapur', 'Navi Mumbai', 19.0169, 73.0415, 4.4, 'General', TRUE, 1),
('Nerul Park Toilet', 'Central Park Road, Sector 23', 'Nerul', 'Navi Mumbai', 19.0342, 73.0190, 4.2, 'Wheelchair Accessible', TRUE, 1)
ON CONFLICT DO NOTHING;


