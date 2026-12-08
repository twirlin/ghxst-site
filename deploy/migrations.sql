-- GHXST launch sign-ups. One row per email address.
CREATE TABLE IF NOT EXISTS signups (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT NOT NULL UNIQUE,
  created_at TEXT NOT NULL,
  utm_source TEXT,
  utm_medium TEXT,
  utm_campaign TEXT,
  utm_content TEXT,
  referrer TEXT,
  country TEXT
);

CREATE INDEX IF NOT EXISTS signups_campaign ON signups (utm_campaign);
-- Which version a sign-up is waiting for: android, mac, windows, ios or other.
-- Comes from the download button they pressed, or else the device they signed up on.
ALTER TABLE signups ADD COLUMN platform TEXT;
