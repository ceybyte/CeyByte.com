CREATE TABLE IF NOT EXISTS download_requests (
 id TEXT PRIMARY KEY, kind TEXT NOT NULL CHECK (kind IN ('personal','business')),
 full_name TEXT NOT NULL, phone TEXT NOT NULL, district TEXT NOT NULL, city TEXT,
 marketing_consent INTEGER NOT NULL DEFAULT 0, terms_version TEXT NOT NULL,
 version TEXT, created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS download_requests_created ON download_requests(created_at);
