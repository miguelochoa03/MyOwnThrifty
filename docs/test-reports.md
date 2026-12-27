# Test runs

## 2026-12-26

Command: `robot --pythonpath tests/robot tests/robot/listings.robot`
API: `GET /listings` on PostgreSQL
Result: 5 passed, 0 failed

| Case | Requirement | Result |
| --- | --- | --- |
| TC-1 GET Listings With No Login | REQ-1 | Pass |
| TC-1 Confirm Every Listing Returned Is In Database | REQ-1 | Pass |
| TC-1 Confirm API Did Not Leave Out A Row In Database | REQ-1 | Pass |
| TC-1 GET Listings Returns Required Fields | REQ-1 | Pass |
| TC-2 Listing Fields Have Required Types And Values | REQ-2 | Pass |

Defects opened: none

Evidence:
- `docs/test-reports/2026-12-26/report.html`
- `docs/test-reports/2026-12-26/log.html`
- `docs/test-reports/2026-12-26/output.xml`