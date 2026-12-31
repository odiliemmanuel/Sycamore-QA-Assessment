# Section 6: Bug Reports

## BUG-001: Zero and Negative Transfer Amounts Accepted

**Severity:** High

**Environment:** ParaBank Demo Application — API (Postman)

**Description:**

The transfer API accepts zero and negative amounts and returns a successful response instead of rejecting them.

**Steps to Reproduce:**

1. Open Postman.
2. Send a POST request to `/services/bank/transfer`.
3. Set `fromAccountId` to `17229`.
4. Set `toAccountId` to `17118`.
5. Set `amount` to `0`.
6. Click Send.
7. Repeat the request with `amount` set to `-10`.

**Expected Result:**

The API should reject zero and negative transfer amounts with an appropriate validation error.

**Actual Result:**

- Amount `0` returned `200 OK` with the message: `Successfully transferred $0 from account #17229 to account #17118`.
- Amount `-10` returned `200 OK` with the message: `Successfully transferred $-10 from account #17229 to account #17118`.

**Evidence:**

Both requests returned `200 OK` with successful transfer messages.

**Risk:**

Accepting invalid transfer amounts can lead to incorrect transaction records and unexpected account balance calculations.

---

## BUG-002: Duplicate Transfers Processed

**Severity:** High

**Environment:** ParaBank Demo Application — API (Postman) and Web Application (Browser)

**Description:**

The application processes repeated transfer submissions instead of preventing duplicate transactions.

**Steps to Reproduce:**

1. Open Postman.
2. Send a POST request to `/services/bank/transfer`.
3. Set `fromAccountId` to `17229`.
4. Set `toAccountId` to `17118`.
5. Set `amount` to `1`.
6. Send the same request twice in quick succession.
7. Check the transaction history for account `17229`.
8. Repeat the test on the website by clicking the Transfer button multiple times.

**Expected Result:**

The application should prevent duplicate submissions from creating multiple transfers for the same intended operation.

**Actual Result:**

Both API requests returned successful responses. Two separate $1 debit transactions were recorded.

Repeated submissions through the website also created multiple debit transactions.

**Evidence:**

- API transaction IDs: `27796` and `28351`.
- Website transaction IDs: `40672`, `40894`, `41116`, `41338`, `41560`, and `41782`.

**Risk:**

Duplicate transfers can cause customers to lose money through repeated debits when they intend to make only one transfer.