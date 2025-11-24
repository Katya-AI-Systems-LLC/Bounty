# Scoring Service - REChain Bounty Pack
Simple Flask-based flag validator and scoreboard API.

Endpoints:
- POST /api/submit {user, flag} -> accepts/rejects flag
- GET /api/scoreboard -> returns simple scoreboard

It connects to the same Postgres database seeded in infra/db/init.sql.
