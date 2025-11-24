# REChain Bug Bounty Report Template (Safe PoC)

**Date:** YYYY-MM-DD
**Researcher:** <your_nick_here>
**Target:** seller.ozon.ru (example)
**Scope:** As per Standoff365/Ozon program
**Test IP(s):** <REDACTED_IP>
**Tools:** Burp Suite, Chrome DevTools, curl, openssl, wget (versions)

---

## 1) Executive summary
Short description of the finding, affected component, and impact. Example: Authorization bypass on /api/v1/orders allowing seller data exposure (owner_id mismatch).

## 2) Affected targets (in-scope)
- https://seller.ozon.ru
- https://api-seller.ozon.ru

## 3) Preconditions
- Test accounts used: `seller_A` (owned), `seller_B` (owned)
- Tokens: redacted (place as `<REDACTED_TOKEN_A>`)
- Time window of testing: YYYY-MM-DD HH:MM UTC

## 4) Safe reproduction steps (minimal PoC)
1. Login as `seller_A` (HAR saved as `artifacts/seller_A_login.har`)
2. Perform GET request:
   - URL: `https://api-seller.ozon.ru/api/v1/orders?order_id=100000123`
   - Headers: `Authorization: Bearer <REDACTED_TOKEN_A>`, `X-Bug-Bounty: <your_nick_here>`
   - Raw request saved: `artifacts/requests/req1.raw`
3. Observed response `artifacts/responses/resp1.redacted.json` — HTTP/200 with `"owner_id": "seller_B"`
4. Expected: HTTP/403 or 404 for resource not owned by `seller_A`

## 5) Impact
Describe data exposures (order contents, PII fields redacted), potential business/financial/reputational damage.

## 6) Evidence & artifacts (redacted)
- artifacts/seller_A_login.har
- artifacts/requests/req1.raw
- artifacts/responses/resp1.redacted.json
- recon/seller_headers.txt
> Ensure all tokens, emails, phones are redacted before sharing publicly with program triage.

## 7) Remediation recommendations
1. Add strict owner_id validation in business logic and API gateway.
2. Introduce middleware to verify resource ownership before returning PII or sensitive data.
3. Add unit/integration tests for ACL (owner vs non-owner).
4. Mask PII in logs and provide RBAC access to logs.

## 8) Severity & notes
Suggested severity: High (authorization/IDOR-like exposure of order/financial data). Final severity determined by triage team.

---
Prepared using REChain Bug-Bounty Pack. Contact: <your_nick_here>
