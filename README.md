# QA Engineer (Mid-Level) — Take-Home Assignment

## Overview

This repository contains my submission for the QA Engineer (Mid-Level) take-home assessment.

The work covers business logic analysis, security testing, bug reporting, test-case documentation, and database validation.

Each section is organised into its own folder.

## Project Structure

```text
assessment/
├── 01-business-logic/
├── 02-postman/
├── 03-appium/
├── 04-playwright/
├── 05-security/
├── 06-bug-reports/
├── 07-test-cases/
├── 08-database/
├── 09-performance/
└── README.md
```

## Sections

### 1. Business Logic and Edge Cases

**Folder:** `01-business-logic/`

Contains the analysis of the wallet transfer requirements, including:

- Transfer amount boundaries.
- KYC daily limits.
- Transfer fees and wallet balance validation.
- PIN validation and account locking.
- Network failures, pending transfers, and refunds.
- Duplicate requests.
- High-risk scenarios and questions for the product owner.

**Deliverable:** `business-logic.md`

### 2. API Testing — Postman

**Folder:** `02-postman/`

**Status: Not completed.**

The Postman collection, environment, collection runner execution, and negative test documentation were not completed.

### 3. Mobile Automation — Appium, Java, TestNG

**Folder:** `03-appium/`

**Status: Not completed.**

The Appium Maven project and required TestNG automation tests were not completed.

### 4. Web Automation — Playwright with JavaScript

**Folder:** `04-playwright/`

**Status: Not completed.**

The Playwright project and required browser automation tests were not completed.

### 5. Security, Error Handling and Failure Scenarios

**Folder:** `05-security/`

Contains security and failure-scenario tests performed against the ParaBank demo bank.

The tests cover:

- Accessing another user's account.
- Attempting a transfer from another user's account.
- Repeating the same transfer request.
- Unusual transfer amounts.
- Missing parameters and error responses.
- Repeated submission of the transfer form.

The observations, expected results, actual results, and associated risks are documented.

### 6. Bug Reports

**Folder:** `06-bug-reports/`

Contains reports for two important issues identified during testing.

Each report includes reproduction steps, expected and actual results, severity, priority, evidence, and impact.

### 7. Test Cases

**Folder:** `07-test-cases/`

Contains eight test cases for the wallet Transfer feature.

The cases cover boundary values, negative scenarios, pending transfers, and duplicate requests.

Each test case includes preconditions, steps, test data, expected result, priority, and type.

### 8. Database Validation

**Folder:** `08-database/`

Contains SQL queries for validating the wallet ledger.

The checks cover:

1. Account balance mismatches.
2. Successful transfers without exactly one debit and one credit.
3. Duplicate debits.
4. Transactions with references missing from the transfers table.
5. Failed transfers with successful debits.
6. Customers exceeding their daily transfer limits.

**Files:**
- `database-validation.sql`
- `database-findings.md`

### 9. Performance Testing — k6

**Folder:** `09-performance/`

**Status: Not executed.**

The k6 performance test was not executed, and no performance results are being reported.

The assessment required testing against `https://test-api.k6.io`, with a maximum of 10 virtual users and a total test duration within the specified limit.

The next steps would be to create and execute the k6 script, capture the console output, and document the p95 response time, error rate, and requests per second.

## Tools and Technologies

- Postman — API testing.
- Java and Maven — automation project setup.
- Appium and TestNG — mobile automation.
- Playwright — web automation.
- SQL — database validation.
- k6 — intended performance testing tool.

## Assumptions

- Fake test data was used.
- The ParaBank demo website and API were treated as test environments.
- The wallet transfer rules supplied in the assessment were used as expected business behaviour.
- Actual application behaviour was documented where it differed from expected behaviour.
- Database validation was based on the ledger rules supplied in the assessment.

## Time Spent

The following table records the actual time spent on each section.

| Section | Time spent |
|---|---:|
| 01 — Business Logic and Edge Cases | 1 hour 10 minutes |
| 02 — API Testing — Postman | 0 |
| 03 — Mobile Automation — Appium | 0 |
| 04 — Web Automation — Playwright | 0 |
| 05 — Security, Error Handling and Failure Scenarios | 2 hours |
| 06 — Bug Reports | 20 minutes |
| 07 — Test Cases | 1 hour 50 minutes |
| 08 — Database Validation | 1 hour |
| 09 — Performance Testing — k6 | 0 |
| **Total** | **6 hours 20 minutes** |

## Next Steps

If more time were available, I would:

- Complete the k6 performance test and capture actual results.
- Complete the API and automation sections.
- Investigate the identified security issues further.
- Expand test coverage where necessary.

## Submission

The repository contains the assessment documents, test cases, SQL queries, and supporting evidence available for the completed work.

The time-tracker screenshot is provided separately as part of the submission.