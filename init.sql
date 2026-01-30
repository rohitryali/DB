-- 1. Create a specific schema or table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT_NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Seed some initial data
INSERT INTO users (username, email) VALUES 
('admin_user', 'admin@example.com'),
('test_dev', 'dev@example.com');

-- 3. (Optional) Create an additional application user
-- Note: Replace 'password123' with a secure secret
CREATE USER app_runtime_user WITH PASSWORD 'password123';
GRANT ALL PRIVILEGES ON TABLE users TO app_runtime_user;
