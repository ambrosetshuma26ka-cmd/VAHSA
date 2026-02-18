CREATE TABLE claims_queries (
    query_id INT AUTO_INCREMENT PRIMARY KEY,
    query_type VARCHAR(255),
    fee FLOAT
    
);
CREATE TABLE reason_for_partial_payment (
    reason_id INT AUTO_INCREMENT PRIMARY KEY,
    reason TEXT
);
CREATE TABLE pmb_conditions (
    condition_id INT AUTO_INCREMENT PRIMARY KEY,
    conditions VARCHAR(255)
);
CREATE TABLE claimsqueries (
    query_id INT AUTO_INCREMENT,
    user_id INT,
    query_type VARCHAR(255),
    diagnosis_code VARCHAR(255),
    procedure_code VARCHAR(255),
    query_description TEXT,
    medical_aid_scheme_name VARCHAR(255),
    medical_aid_scheme_plan VARCHAR(255),
    claim_reference_number VARCHAR(255),
    reason_of_rejection TEXT,
    date_of_service DATE,
    amount_billed DECIMAL(10, 2),
    amount_paid DECIMAL(10, 2),
    reason_for_partial_payment_or_nonpayment VARCHAR(255),
    pmb_conditions VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file VARCHAR(255),
    clinical_code_id INT,
    PRIMARY KEY (query_id),
    INDEX (clinical_code_id)
);

CREATE TABLE user_engagement (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    visit_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    reset_code VARCHAR(10),
    question_1 TEXT,
    question_2 TEXT,
    question_3 TEXT,
    answer_1 TEXT,
    answer_2 TEXT,
    answer_3 TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INT(11) AUTO_INCREMENT,
    title VARCHAR(10),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bhf_number VARCHAR(20),
    practice_type VARCHAR(100),
    telephone VARCHAR(20),
    email VARCHAR(100),
    password_hash VARCHAR(255),
    specialization VARCHAR(255),
    address VARCHAR(255),
    reset_code VARCHAR(255),
    OTP VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    email_verified TINYINT(1) DEFAULT 0,
    reset_expiry INT(11),
    otp_expiry INT(11),
    PRIMARY KEY (user_id),
    INDEX (email)
);
CREATE TABLE medicolegal (
    query_id INT AUTO_INCREMENT,
    user_id INT,
    query_type VARCHAR(100),
    case_description TEXT,
    fee DECIMAL(10, 2) DEFAULT 0.00,
    file VARCHAR(255),
    required_service_id INT,
    PRIMARY KEY (query_id),
    INDEX (user_id),
    INDEX (required_service_id)
);
CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT,
    user_email VARCHAR(255),
    billing_first_name VARCHAR(100),
    billing_last_name VARCHAR(100),
    billing_address TEXT,
    billing_city VARCHAR(100),
    billing_postal_code VARCHAR(10),
    billing_province VARCHAR(100),
    billing_country VARCHAR(100),
    query_name VARCHAR(100),
    query_price DECIMAL(10, 2),
    total_price DECIMAL(10, 2),
    payment_status VARCHAR(50),
    invoice_pdf LONGBLOB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (invoice_id)
);
