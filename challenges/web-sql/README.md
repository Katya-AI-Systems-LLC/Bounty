# Web SQL Challenge (T1) - REChain Bounty Pack
Deliberately vulnerable Flask app demonstrating SQL Injection.

## Goal
Exploit the `/search?name=` endpoint to extract data from the database. The database contains a seeded flag in the `flags` table (challenge_id = 'web-sql').

## Run locally
```bash
docker-compose up --build
# then open http://localhost:8081/ and try /search?name=... for injection
```
## Hint
Try searching for `' OR '1'='1` or use UNION-based injection to read other tables.
