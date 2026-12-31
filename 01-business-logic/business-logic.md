
# Section 1: Business Logic and Edge Cases

## 1. Objective

The objective of this testing exercise is to validate the
business rules of a wallet-to-bank transfer feature.

Testing will focus on amount validation, KYC daily limits,
transaction fees, wallet balance, PIN validation,
beneficiary confirmation, duplicate requests and
network failure handling.

## 2. Test Scenarios

### A. Amount Validation

| ID | Scenario | Expected Result |
|---|---|---|
| TC01 | Transfer below minimum (₦99) | Reject transfer |
| TC02 | Transfer minimum amount (₦100) | Accept if other conditions pass |
| TC03 | Transfer maximum amount (₦1,000,000) | Accept if other conditions pass |
| TC04 | Transfer above maximum (₦1,000,001) | Reject transfer |
| TC05 | Transfer zero amount | Reject transfer |
| TC06 | Transfer negative amount | Reject transfer |
| TC07 | Enter non-numeric amount | Reject with validation error |

### B. Transaction Fees and Balance

| ID | Scenario | Expected Result |
|---|---|---|
| TC08 | Transfer ₦5,000 | Charge ₦25 fee |
| TC09 | Transfer ₦5,001 | Charge ₦50 fee |
| TC10 | Wallet has exactly amount plus fee | Allow transfer |
| TC11 | Wallet has enough for amount but not fee | Reject transfer |
| TC12 | Wallet has insufficient balance | Reject without debiting wallet |

### C. Daily KYC Limits

| ID | Scenario | Expected Result |
|---|---|---|
| TC13 | Tier 1 sends exactly ₦50,000 daily | Allow transfer |
| TC14 | Tier 1 exceeds ₦50,000 daily | Reject transfer |
| TC15 | Tier 2 sends within ₦200,000 daily limit | Allow transfer |
| TC16 | Tier 3 sends within ₦5,000,000 daily limit | Allow transfer |
| TC17 | Multiple transfers cumulatively exceed daily limit | Reject the transfer that exceeds the limit |

### D. PIN and Beneficiary Validation

| ID | Scenario | Expected Result |
|---|---|---|
| TC18 | Enter correct four-digit PIN | Proceed with transfer |
| TC19 | Enter incorrect PIN three times | Lock transfers for 24 hours |
| TC20 | Transfer to user's own account | Reject transfer |
| TC21 | User does not confirm beneficiary name | Do not proceed with transfer |

### E. Network and Duplicate Requests

| ID | Scenario | Expected Result |
|---|---|---|
| TC22 | Bank does not respond within timeout | Mark transfer as Pending |
| TC23 | Pending transfer later fails | Return money to wallet |
| TC24 | Retry the same transfer request | Do not debit twice |
| TC25 | Network fails after transfer initiation | Maintain a consistent transaction state |
| TC26 | User submits transfer twice quickly | Process only one transaction |

## 3. Top Three Riskiest Scenarios

### Risk 1: Duplicate Transfers

If the same request is processed twice, the customer may
lose money unnecessarily.

This could lead to financial losses, customer complaints
and loss of trust.

### Risk 2: Incorrect Balance and Fee Calculation

If the application does not correctly calculate the
transaction fee or check the available wallet balance,
customers may be incorrectly debited or their balance
may become negative.

This creates financial discrepancies.

### Risk 3: Incorrect Pending Transaction Handling

If a bank does not respond and the application incorrectly
marks the transaction as successful or failed, the customer
may experience an incorrect debit or refund.

This could result in financial loss and reconciliation
problems.

## 4. Questions for the Product Owner

1. Does the daily transfer limit reset at midnight or use
   a rolling 24-hour period?

2. Is the transaction fee included when calculating the
   daily transfer limit?

3. When a transfer becomes Pending, should the wallet
   immediately deduct or reserve the amount?

4. Does the 24-hour PIN lock expire automatically?

5. What happens when the beneficiary name returned by
   the bank differs from the expected name?

6. Are decimal transfer amounts supported?

7. Can users cancel a Pending transaction?

8. How should the system handle a bank response that
   arrives after the transaction has timed out?

## 5. Assumptions

- All transfers are denominated in Nigerian Naira.
- The daily limit is based on the total transfer amount,
  excluding transaction fees, pending product-owner
  clarification.
- A successful transfer must not cause a negative wallet
  balance.
- Repeated requests must not cause duplicate debits.
- The application must preserve transaction consistency
  when external bank services fail.

