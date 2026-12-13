-- Query 1: Active accounts with balance between Rp 1,000,000 and Rp 20,000,000, ordered highest to lowest
SELECT
    account_number,
    customer_id,
    account_type,
    balance,
    status
FROM accounts
WHERE status = 'ACTIVE'
  AND balance BETWEEN 1000000.00 AND 20000000.00
ORDER BY balance DESC;

-- Query 2: Transactions via 'MOBILE_BANKING' with status 'SUCCESS'
SELECT
    transaction_id,
    account_number,
    reference_number,
    amount,
    channel,
    status,
    transaction_date
FROM transactions
WHERE channel = 'MOBILE_BANKING'
  AND status = 'SUCCESS'
ORDER BY transaction_date DESC;

-- Query 3: Customers whose name contains 'Aminah' or 'Herawan' (case-insensitive)
SELECT
    customer_id,
    cif_number,
    full_name,
    email,
    status
FROM customers
WHERE full_name ILIKE '%Aminah%'
   OR full_name ILIKE '%Herawan%';

-- Query 4: Top 2 transactions with the largest transfer amount
SELECT
    transaction_id,
    account_number,
    reference_number,
    amount,
    channel,
    status
FROM transactions
ORDER BY amount DESC
LIMIT 2;

-- Query 5: Failed transactions and their reasons where reference_number starts with 'TRX-2026'
SELECT
    transaction_id,
    account_number,
    reference_number,
    amount,
    channel,
    status,
    failure_reason
FROM transactions
WHERE status = 'FAILED'
  AND reference_number LIKE 'TRX-2026%';