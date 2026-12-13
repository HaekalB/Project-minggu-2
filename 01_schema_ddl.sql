CREATE DATABASE core_banking_db;

-- Open a Query Tool connected to core_banking_db before running the tables below:

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    cif_number VARCHAR(16) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20) NOT NULL,
    id_card_number VARCHAR(16) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_customer_status CHECK (status IN ('ACTIVE', 'BLOCKED', 'DORMANT'))
);

CREATE TABLE accounts (
    account_number VARCHAR(20) PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    account_type VARCHAR(20) DEFAULT 'SAVINGS' NOT NULL,
    balance NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
    currency VARCHAR(3) DEFAULT 'IDR' NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_account_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT chk_account_balance_positive CHECK (balance >= 0.00),
    CONSTRAINT chk_account_status CHECK (status IN ('ACTIVE', 'BLOCKED', 'CLOSED'))
);

ALTER TABLE accounts
ADD CONSTRAINT accounts_customers_fk
FOREIGN KEY (customer_id) 
REFERENCES customers(customer_id)
ON UPDATE CASCADE
ON DELETE NO ACTION;

CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL,
    reference_number VARCHAR(50) NOT NULL UNIQUE,
    transaction_type VARCHAR(30) DEFAULT 'TRANSFER' NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    failure_reason VARCHAR(255),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_transaction_account FOREIGN KEY (account_number)
        REFERENCES accounts(account_number)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_transaction_amount_positive CHECK (amount > 0.00),
    CONSTRAINT chk_transaction_channel CHECK (channel IN ('MOBILE_BANKING', 'INTERNET_BANKING', 'ATM', 'TELLER')),
    CONSTRAINT chk_transaction_status CHECK (status IN ('SUCCESS', 'FAILED', 'PENDING')),
    CONSTRAINT chk_transaction_failure_reason CHECK (
        (status = 'FAILED' AND failure_reason IS NOT NULL)
        OR (status <> 'FAILED')
    )
);