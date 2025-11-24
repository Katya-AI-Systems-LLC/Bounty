-- init.sql for CTF (using flag_hash for safer storage)
CREATE TABLE IF NOT EXISTS flags (
  id SERIAL PRIMARY KEY,
  challenge_id TEXT NOT NULL,
  flag_hash TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS submissions (
  id SERIAL PRIMARY KEY,
  user_name TEXT,
  challenge_id TEXT,
  flag TEXT,
  accepted BOOLEAN,
  submitted_at TIMESTAMP DEFAULT now()
);

-- seed a flag for web-sql challenge (hash stored)
-- RECHAIN{sql_injection_success_2025}
INSERT INTO flags (challenge_id, flag_hash) VALUES ('web-sql', '06c9e3fac76329ad73fb6370c46b0162131a4f708672b0b78e0f78f28e45da70') ON CONFLICT DO NOTHING;
INSERT INTO flags (challenge_id, flag_hash) VALUES ('binary-reverse', '0cd2e818a12755e3ebd820b514d80d464a0aabb8a5baf7541622aa5c918ac0cc') ON CONFLICT DO NOTHING;
INSERT INTO flags (challenge_id, flag_hash) VALUES ('forensics-disk', 'da930aa0fb4c6e613bc7bb3d992cd6600fae414a17bab3fe287919304d0f7e91') ON CONFLICT DO NOTHING;
INSERT INTO flags (challenge_id, flag_hash) VALUES ('priv-esc-suid', '39ddb9ec5073f375274ad3b5c00bbd6faf3b87f488370e6e284f8e52aa74e9e0') ON CONFLICT DO NOTHING;
