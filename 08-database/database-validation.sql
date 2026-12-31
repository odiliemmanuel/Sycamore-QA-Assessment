
-- SECTION 8: DATABASE VALIDATION

-- QUERY 1:
-- Find accounts whose stored balance does not match
-- the balance calculated from successful transactions.

SELECT
    a.account_id,
    a.balance AS stored_balance,

    COALESCE(
            SUM(
                    CASE
                        WHEN t.type = 'CREDIT' THEN t.amount
                        WHEN t.type = 'DEBIT' THEN -t.amount
                        ELSE 0
                        END
            ),
            0
    ) AS calculated_balance,

    a.balance - COALESCE(
            SUM(
                    CASE
                        WHEN t.type = 'CREDIT' THEN t.amount
                        WHEN t.type = 'DEBIT' THEN -t.amount
                        ELSE 0
                        END
            ),
            0
                ) AS difference

FROM accounts a

         LEFT JOIN transactions t
                   ON a.account_id = t.account_id
                       AND t.status = 'SUCCESS'

GROUP BY
    a.account_id,
    a.balance

HAVING
    a.balance <> COALESCE(
            SUM(
                    CASE
                        WHEN t.type = 'CREDIT' THEN t.amount
                        WHEN t.type = 'DEBIT' THEN -t.amount
                        ELSE 0
                        END
            ),
            0
                 )

ORDER BY a.account_id;





-- QUERY 2:
-- Find successful transfers that do not have exactly
-- one successful DEBIT and one successful CREDIT.

SELECT
    tr.reference,
    tr.sender_account_id,
    tr.receiver_account_id,

    SUM(
            CASE
                WHEN t.type = 'DEBIT'
                    AND t.status = 'SUCCESS'
                    THEN 1 ELSE 0
                END
    ) AS debit_count,

    SUM(
            CASE
                WHEN t.type = 'CREDIT'
                    AND t.status = 'SUCCESS'
                    THEN 1 ELSE 0
                END
    ) AS credit_count

FROM transfers tr

         LEFT JOIN transactions t
                   ON tr.reference = t.reference

WHERE tr.status = 'SUCCESS'

GROUP BY
    tr.reference,
    tr.sender_account_id,
    tr.receiver_account_id

HAVING
    debit_count <> 1
    OR credit_count <> 1;





-- QUERY 3:
-- Find transaction references that have more than
-- one successful DEBIT on the same account.

SELECT
    reference,
    account_id,
    COUNT(*) AS debit_count

FROM transactions

WHERE
    type = 'DEBIT'
  AND status = 'SUCCESS'

GROUP BY
    reference,
    account_id

HAVING COUNT(*) > 1;






-- QUERY 4:
-- Find transaction references that do not exist
-- in the transfers table, excluding FND- references.

SELECT
    t.reference,
    t.account_id,
    t.type,
    t.amount,
    t.status

FROM transactions t

         LEFT JOIN transfers tr
                   ON t.reference = tr.reference

WHERE
    tr.reference IS NULL
  AND t.reference NOT LIKE 'FND-%';







-- QUERY 5:
-- Find failed transfers that still have a successful DEBIT.

SELECT
    tr.reference,
    tr.sender_account_id,
    tr.amount,
    tr.status AS transfer_status,
    t.amount AS debited_amount,
    t.status AS transaction_status

FROM transfers tr

         INNER JOIN transactions t
                    ON tr.reference = t.reference

WHERE
    tr.status = 'FAILED'
  AND t.type = 'DEBIT'
  AND t.status = 'SUCCESS';














-- QUERY 6:
-- Find customers whose successful daily transfer amount
-- exceeds their KYC tier limit.

SELECT
    c.customer_id,
    c.name,
    c.kyc_tier,
    DATE(tr.created_at) AS transfer_date,
    SUM(tr.amount) AS total_transferred,

    CASE
    WHEN c.kyc_tier = 'T1' THEN 50000
    WHEN c.kyc_tier = 'T2' THEN 200000
    WHEN c.kyc_tier = 'T3' THEN 5000000
END AS daily_limit

FROM customers c

INNER JOIN accounts a
    ON c.customer_id = a.customer_id

INNER JOIN transfers tr
    ON a.account_id = tr.sender_account_id

WHERE tr.status = 'SUCCESS'

GROUP BY
    c.customer_id,
    c.name,
    c.kyc_tier,
    DATE(tr.created_at)

HAVING
    SUM(tr.amount) >
    CASE
        WHEN c.kyc_tier = 'T1' THEN 50000
        WHEN c.kyc_tier = 'T2' THEN 200000
        WHEN c.kyc_tier = 'T3' THEN 5000000
END

ORDER BY transfer_date, c.customer_id;
