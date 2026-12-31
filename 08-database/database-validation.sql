-- SECTION 8: DATABASE VALIDATION
-- SQL written for the schema given in the assessment.


-- QUERY 1:
-- Find accounts whose stored balance differs from the balance
-- calculated from all SUCCESS transactions. Show the difference.

SELECT
    a.account_id,
    a.balance AS stored_balance,
    COALESCE(
        SUM(
            CASE
                WHEN t.txn_type = 'CREDIT' THEN t.amount
                WHEN t.txn_type = 'DEBIT' THEN -t.amount
                ELSE 0
            END
        ),
        0
    ) AS calculated_balance,
    a.balance - COALESCE(
        SUM(
            CASE
                WHEN t.txn_type = 'CREDIT' THEN t.amount
                WHEN t.txn_type = 'DEBIT' THEN -t.amount
                ELSE 0
            END
        ),
        0
    ) AS difference
FROM accounts AS a
LEFT JOIN transactions AS t
    ON a.account_id = t.account_id
    AND t.status = 'SUCCESS'
GROUP BY
    a.account_id,
    a.balance
HAVING
    a.balance <> COALESCE(
        SUM(
            CASE
                WHEN t.txn_type = 'CREDIT' THEN t.amount
                WHEN t.txn_type = 'DEBIT' THEN -t.amount
                ELSE 0
            END
        ),
        0
    )
ORDER BY a.account_id;






-- QUERY 2:
-- Find SUCCESS transfers that do not have exactly one SUCCESS
-- DEBIT and exactly one SUCCESS CREDIT transaction.

SELECT
    tr.reference,
    tr.from_account_id,
    tr.to_account_id,
    SUM(
        CASE
            WHEN t.txn_type = 'DEBIT' AND t.status = 'SUCCESS'
            THEN 1 ELSE 0
        END
    ) AS debit_count,
    SUM(
        CASE
            WHEN t.txn_type = 'CREDIT' AND t.status = 'SUCCESS'
            THEN 1 ELSE 0
        END
    ) AS credit_count
FROM transfers AS tr
LEFT JOIN transactions AS t
    ON tr.reference = t.reference
WHERE tr.status = 'SUCCESS'
GROUP BY
    tr.reference,
    tr.from_account_id,
    tr.to_account_id
HAVING
    SUM(
        CASE
            WHEN t.txn_type = 'DEBIT' AND t.status = 'SUCCESS'
            THEN 1 ELSE 0
        END
    ) <> 1
    OR
    SUM(
        CASE
            WHEN t.txn_type = 'CREDIT' AND t.status = 'SUCCESS'
            THEN 1 ELSE 0
        END
    ) <> 1;





-- QUERY 3:
-- Find references debited more than once on the same account.

SELECT
    reference,
    account_id,
    COUNT(*) AS debit_count
FROM transactions
WHERE
    txn_type = 'DEBIT'
    AND status = 'SUCCESS'
GROUP BY
    reference,
    account_id
HAVING COUNT(*) > 1;






-- QUERY 4:
-- Find transaction references that do not exist in transfers.
-- FND- references are wallet funding and are intentionally excluded.

SELECT
    t.reference,
    t.account_id,
    t.txn_type,
    t.amount,
    t.status
FROM transactions AS t
LEFT JOIN transfers AS tr
    ON t.reference = tr.reference
WHERE
    tr.reference IS NULL
    AND t.reference NOT LIKE 'FND-%';






-- QUERY 5:
-- Find FAILED transfers that still have a SUCCESS DEBIT.

SELECT
    tr.reference,
    tr.from_account_id,
    tr.amount,
    tr.status AS transfer_status,
    t.amount AS debited_amount,
    t.status AS transaction_status
FROM transfers AS tr
INNER JOIN transactions AS t
    ON tr.reference = t.reference
WHERE
    tr.status = 'FAILED'
    AND t.txn_type = 'DEBIT'
    AND t.status = 'SUCCESS';





-- QUERY 6:
-- Find customers whose total SUCCESS transfer amount on one day
-- exceeds their KYC-tier daily limit. The fee is not included.
-- KYC tiers are stored as integers: 1, 2, and 3.

SELECT
    c.customer_id,
    c.full_name,
    c.kyc_tier,
    DATE(tr.created_at) AS transfer_date,
    SUM(tr.amount) AS total_transferred,
    CASE
        WHEN c.kyc_tier = 1 THEN 50000
        WHEN c.kyc_tier = 2 THEN 200000
        WHEN c.kyc_tier = 3 THEN 5000000
    END AS daily_limit
FROM customers AS c
INNER JOIN accounts AS a
    ON c.customer_id = a.customer_id
INNER JOIN transfers AS tr
    ON a.account_id = tr.from_account_id
WHERE
    tr.status = 'SUCCESS'
GROUP BY
    c.customer_id,
    c.full_name,
    c.kyc_tier,
    DATE(tr.created_at)
HAVING
    SUM(tr.amount) >
    CASE
        WHEN c.kyc_tier = 1 THEN 50000
        WHEN c.kyc_tier = 2 THEN 200000
        WHEN c.kyc_tier = 3 THEN 5000000
    END
ORDER BY
    transfer_date,
    c.customer_id;
