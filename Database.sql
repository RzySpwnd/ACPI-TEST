CREATE DATABASE cpisf_db;
USE cpisf_db;

CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE departments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(20) UNIQUE NOT NULL,
  name VARCHAR(150) NOT NULL,
  tagline VARCHAR(150),
  description TEXT
);

CREATE TABLE users (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(120) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,  -- BCrypt hash, NEVER plain text
  role_id INT NOT NULL,
  department_id INT NULL,
  enabled BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (role_id) REFERENCES roles(id),
  FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE units (            -- sub-units like "Superforecasting & Foresight"
  id INT AUTO_INCREMENT PRIMARY KEY,
  department_id INT NOT NULL,
  name VARCHAR(150) NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE reports (          -- intelligence reports, briefs, alerts
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  type ENUM('REPORT','BRIEF','ALERT','FORECAST') NOT NULL,
  content TEXT,
  status ENUM('DRAFT','REVIEW','PUBLISHED') DEFAULT 'DRAFT',
  author_id BIGINT,
  department_id INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (author_id) REFERENCES users(id),
  FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE audit_logs (       -- for Governance / Security unit
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT,
  action VARCHAR(200),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO roles(name) VALUES
('SUPER_ADMIN'),('EXECUTIVE_DIRECTOR'),('BOARD_MEMBER'),
('DIVISION_HEAD'),('STAFF'),('PUBLIC_USER');

INSERT INTO departments(code,name,tagline) VALUES
('IAKI','Intelligence Acquisition & Knowledge Infrastructure Division','Gather. Organize. Preserve.'),
('CIID','Competitive Intermediary Intelligence Division','Analyze. Forecast. Advise.'),
('PRSC','Public Relations & Strategic Communications Division','Inform. Engage. Build Trust.'),
('IGDD','Institutional Governance & Development Division','Ensure. Empower. Sustain.'),
('SUPP','Support Services & Infrastructure','Enable the whole organization');
