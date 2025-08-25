-- Drop the entire database if it already exists
DROP DATABASE IF EXISTS ELogisticsTendering;

-- Create and select the new database
CREATE DATABASE ELogisticsTendering;
USE ELogisticsTendering;

-- USERS table
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    company_name VARCHAR(255) NOT NULL UNIQUE,
    location VARCHAR(255),
    mobile_number VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('LSP', '3PL') NOT NULL,
    fcm_token VARCHAR(512),
    
    CONSTRAINT chk_role CHECK (
        role IN ('LSP', '3PL')
    ),
    CONSTRAINT chk_mobile_number CHECK (
        mobile_number REGEXP '^[6-9][0-9]{9}$'
    ),
    CONSTRAINT chk_password CHECK (
        password REGEXP '^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).{8,}$'
    )
);

-- TENDERS table (Created by 3PL)
CREATE TABLE tenders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tender_no VARCHAR(50) NOT NULL UNIQUE,
    source_location VARCHAR(255) NOT NULL,
    destination_location VARCHAR(255) NOT NULL,
    pickup_date DATE NOT NULL,
    drop_date DATE NOT NULL,
    weight DECIMAL(10, 2) NOT NULL,
    special_instructions TEXT,
    status ENUM('ACTIVE', 'PENDING', 'COMPLETED') DEFAULT 'ACTIVE',
    created_by VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tender_price DECIMAL(10, 2) NOT NULL,

    CONSTRAINT fk_tender_creator FOREIGN KEY (created_by) REFERENCES users(company_name) ON DELETE CASCADE,
    CONSTRAINT chk_status CHECK (
        status IN ('ACTIVE', 'PENDING', 'COMPLETED')
    )
);

-- LSP_RESPONSES table (One entry per tender per LSP, inserted at broadcast)
CREATE TABLE lsp_responses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tender_no VARCHAR(50) NOT NULL,
    lsp_company_name VARCHAR(255) NOT NULL,

    -- Copied fields from tenders
    source_location VARCHAR(255) NOT NULL,
    destination_location VARCHAR(255) NOT NULL,
    pickup_date DATE NOT NULL,
    drop_date DATE NOT NULL,
    weight DECIMAL(10, 2) NOT NULL,
    special_instructions TEXT,
    tender_price DECIMAL(10, 2) NOT NULL,
    created_by_company_name VARCHAR(255) NOT NULL,

    -- Response fields by LSP
    estimated_arrival_date DATE,
    bid_price DECIMAL(10, 2),
    lsp_message TEXT,
    status ENUM('ACTIVE', 'INPROCESS', 'COMPLETED', 'PENDING') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_lsp_user FOREIGN KEY (lsp_company_name) REFERENCES users(company_name) ON DELETE CASCADE,
    CONSTRAINT fk_lsp_creator FOREIGN KEY (created_by_company_name) REFERENCES users(company_name) ON DELETE CASCADE,
    CONSTRAINT fk_lsp_tender FOREIGN KEY (tender_no) REFERENCES tenders(tender_no) ON DELETE CASCADE
);

-- Test Query
SELECT * FROM lsp_responses;
