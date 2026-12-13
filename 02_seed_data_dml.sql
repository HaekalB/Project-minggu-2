-- 1. Seed Customers (4 rows; includes 'Aminah' and 'Herawan' variations for Query 3)
INSERT INTO customers (cif_number, full_name, email, phone_number, id_card_number, status)
VALUES
    ('CIF0000000000001', 'Siti Aminah Putri', 'siti.aminah@example.com', '081234567801', '3175010101990001', 'ACTIVE'),
    ('CIF0000000000002', 'Budi Herawan', 'budi.herawan@example.com', '081234567802', '3175010202990002', 'ACTIVE'),
    ('CIF0000000000003', 'Rizky Pratama', 'rizky.pratama@example.com', '081234567803', '3175010303990003', 'ACTIVE'),
    ('CIF0000000000004', 'Dewi Lestari', 'dewi.lestari@example.com', '081234567804', '3175010404990004', 'BLOCKED');

-- 2. Seed Accounts (4 rows; varied balances for Query 1)
INSERT INTO accounts (account_number, customer_id, account_type, balance, currency, status)
VALUES
    ('1001000001', 1, 'SAVINGS', 15500000.00, 'IDR', 'ACTIVE'),   -- inside 1M..20M & ACTIVE
    ('1001000002', 2, 'SAVINGS',  3250000.00, 'IDR', 'ACTIVE'),   -- inside 1M..20M & ACTIVE
    ('1001000003', 3, 'SAVINGS', 45000000.00, 'IDR', 'ACTIVE'),   -- above 20M
    ('1001000004', 4, 'SAVINGS',   750000.00, 'IDR', 'BLOCKED');  -- below 1M & BLOCKED

-- 3. Seed Transactions (6 rows; success, over limit, insufficient balance, TRX-2026 refs)
INSERT INTO transactions (
    account_number, reference_number, transaction_type, amount, channel, status, failure_reason
)
VALUES
    ('1001000001', 'TRX-2026-0001', 'TRANSFER',  2500000.00, 'MOBILE_BANKING',   'SUCCESS', NULL),
    ('1001000003', 'TRX-2026-0002', 'TRANSFER', 12000000.00, 'INTERNET_BANKING', 'SUCCESS', NULL),
    ('1001000002', 'TRX-2026-0003', 'TRANSFER',   500000.00, 'MOBILE_BANKING',   'SUCCESS', NULL),
    ('1001000001', 'TRX-2026-0004', 'TRANSFER', 50000000.00, 'MOBILE_BANKING',   'FAILED',  'Melebihi batas limit transfer harian (over limit)'),
    ('1001000002', 'TRX-2026-0005', 'TRANSFER', 10000000.00, 'ATM',              'FAILED',  'Saldo tidak mencukupi (insufficient balance)'),
    ('1001000003', 'TRX-2026-0006', 'TRANSFER',  1500000.00, 'TELLER',           'FAILED',  'Rekening tujuan tidak valid');


SELECT * FROM customers ORDER BY customer_id;
SELECT * FROM accounts ORDER BY account_number;
SELECT * FROM transactions ORDER BY transaction_id;