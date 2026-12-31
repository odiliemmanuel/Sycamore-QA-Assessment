# Section 8 — Database Validation Findings

The queries in `database-validation.sql` were written against the table and column names in the assessment's supplied schema.

## Findings

| Check | Finding in supplied data | What is wrong | Recommended next step |
|---|---|---|---|
| 1. Stored balance mismatch | Account 1001: stored ₦71,900; calculated ₦86,900; difference -₦15,000. Account 1002: stored ₦52,900; calculated ₦50,875; difference ₦2,025. Account 1003: stored ₦101,950; calculated ₦100,950; difference ₦1,000. | The stored balances do not agree with the net total of SUCCESS credits and debits. | Investigate the ledger entries and balance-update history for each account. Reconcile the balances and correct them only after confirming the source of each discrepancy. |
| 2. Successful transfer missing exactly one debit and one credit | `TRF-0004` has two SUCCESS DEBIT transactions and one SUCCESS CREDIT transaction. | The transfer has been debited twice from the sender, although only one debit should exist. | Investigate the duplicate debit, reverse any confirmed excess debit through an auditable correction, and review duplicate-request/idempotency handling. |
| 3. Reference debited more than once on the same account | `TRF-0004` has two SUCCESS DEBIT entries against account `1002`. | The same transfer reference debited the same account twice. | Investigate both debit entries and ensure the duplicate amount is corrected safely. Add or strengthen duplicate-debit prevention. |
| 4. Transaction reference missing from transfers | `TRF-0099` appears in transactions but has no matching transfer record. | A successful debit exists without a corresponding transfer record. | Trace the reference through application and payment logs. Determine whether the transfer record was not created or the debit is invalid, then reconcile it with an auditable correction. |
| 5. Failed transfer with successful debit | `TRF-0005` is marked FAILED, but account `1001` has a SUCCESS DEBIT of ₦8,050. | The sender was debited even though the transfer is marked failed. | Investigate the transfer outcome and refund the sender if the transfer genuinely failed. Ensure failed transfers cannot retain a successful debit. |
| 6. Customer exceeded daily transfer limit | No matching rows were found in the supplied sample data. | No customer in the sample data has SUCCESS transfers exceeding their daily tier limit on a single day. | No data correction is indicated by this check. Keep this query as a monitoring check and test it with an over-limit scenario as well. |

## Notes and assumptions

- Only transactions with status `SUCCESS` are included when calculating balances and successful transfer totals.
- The daily limit calculation sums `transfers.amount` only; it does not include the transfer fee, as instructed.
- The schema stores KYC tiers as integers: `1`, `2`, and `3`, corresponding to Tier 1, Tier 2, and Tier 3.
- A difference is calculated as `stored_balance - calculated_balance`. A negative value means the stored balance is lower than the calculated balance; a positive value means it is higher.
- The findings identify inconsistencies in the supplied sample data. They do not, by themselves, establish the root cause; investigate the ledger and application logs before making corrections.
