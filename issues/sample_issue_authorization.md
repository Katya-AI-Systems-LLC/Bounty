Title: Potential authorization issue on /api/v1/orders (anonymized)
Body:
Summary: On the Order API, a test account observed responses containing owner_id belonging to different test account.
Steps to reproduce (safe PoC):
- Login as test seller_A (HAR saved)
- GET /api/v1/orders?order_id=100000123 with Authorization: Bearer <REDACTED_TOKEN_A>
- Observe HTTP/200 with owner_id != seller_A
Artifacts: artifacts/requests/..., artifacts/responses/...
