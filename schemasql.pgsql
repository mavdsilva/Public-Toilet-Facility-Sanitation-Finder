-- Create the database (run only once)
CREATE DATABASE toilet_finder_db;

-- Connect to the database
\c toilet_finder_db;

-- Create your schema
CREATE SCHEMA toilet_finder_schema AUTHORIZATION postgres;

-- Optional: verify it exists
\dn;
ALTER USER postgres WITH PASSWORD 'new_secure_password';