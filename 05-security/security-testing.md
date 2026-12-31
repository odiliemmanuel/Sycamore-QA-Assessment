# Section 5: Security, Error Handling and Failure Scenarios

| Test | Steps | Expected | Actual | Risk |
|---|---|---|---|---|
| SEC-01: Access another user's account | Request `GET /accounts/17118` using User A's setup in Postman. | User A should not be able to access User B's account details. | Returned `200 OK` with account ID `17118`, customer ID `13877`, and balance `515.50`. Authentication status was not confirmed. | High |
| SEC-02: Transfer from another user's account | Send a transfer request using account `17118` as the sender and account `17229` as the recipient. | The system should prevent a user from transferring money from another customer's account. | The request returned `200 OK`. The system confirmed a `$1` transfer from account `17118` to `17229`. Both account balances changed as expected. | High |
| SEC-03: Duplicate transfer request | Sent the same `$1` transfer request twice in quick succession from account `17229` to account `17118`. | The system should prevent the same transfer from being processed twice. | Both requests returned success. Account `17229` had two separate `$1` debit transactions (IDs `27796` and `28351`). | High |
| SEC-04: Unusual transfer amounts | Sent transfer requests with amounts `0`, `-10`, and `abc` from account `17229` to account `17118`. | The system should reject zero, negative, and non-numeric transfer amounts. | The `0` and `-10` requests both returned `200 OK` with successful transfer messages. The `abc` request returned `404`. | High |
| SEC-05: Missing required parameter | Sent a transfer request with `fromAccountId=17229` and `amount=10`, leaving out `toAccountId`. | The API should reject the request with a clear validation message without exposing internal technical details. | Returned `400 Bad Request` with the message `Could not find account number 17229 and/or 0`. No stack trace or SQL details were exposed. | Medium |
| SEC-06: Multiple transfer submissions | Opened the transfer page, selected accounts `17229` and `17118`, entered `$1`, and clicked the Transfer button repeatedly. | The application should prevent multiple submissions of the same transfer. | Six separate `$1` debit transactions appeared in the transaction history (IDs `40672`, `40894`, `41116`, `41338`, `41560`, and `41782`). | High |

## Security and Failure Checks for Money-Moving APIs

- Verify that users can only access and transfer money from accounts they are authorized to use.
- Check that duplicate requests cannot cause multiple debits or credits.
- Validate transfer amounts, including zero, negative, unusually large, and non-numeric values.
- Ensure failed or incomplete transactions do not debit customers, and error messages do not expose sensitive system information.